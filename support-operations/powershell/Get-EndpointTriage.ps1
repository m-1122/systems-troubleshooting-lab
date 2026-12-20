#requires -Version 5.1
<#
.SYNOPSIS
    Collects a read-only Windows endpoint snapshot for authorized helpdesk triage.

.DESCRIPTION
    Reads basic OS, uptime, local disk, and selected service information.
    Network configuration is excluded by default. Use -IncludeNetworkDetails
    only when required and authorized because IP and DNS details can be sensitive.

    This script does not change system state, stop/start services, reset accounts,
    modify network settings, install software, or make remote connections.

    Draft status: not yet validated in the author's Windows lab.
#>

[CmdletBinding()]
param(
    [switch]$IncludeNetworkDetails
)

$ErrorActionPreference = 'Stop'

function Get-CheckResult {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [scriptblock]$Action
    )

    try {
        [pscustomobject]@{
            Name   = $Name
            Status = 'OK'
            Data   = (& $Action)
            Error  = $null
        }
    }
    catch {
        [pscustomobject]@{
            Name   = $Name
            Status = 'ERROR'
            Data   = $null
            Error  = $_.Exception.Message
        }
    }
}

$osResult = Get-CheckResult -Name 'OperatingSystem' -Action {
    $os = Get-CimInstance -ClassName Win32_OperatingSystem
    $uptime = New-TimeSpan -Start $os.LastBootUpTime -End (Get-Date)

    [pscustomobject]@{
        Caption       = $os.Caption
        Version       = $os.Version
        BuildNumber   = $os.BuildNumber
        LastBoot      = $os.LastBootUpTime
        UptimeHours   = [math]::Round($uptime.TotalHours, 1)
        Architecture  = $os.OSArchitecture
    }
}

$diskResult = Get-CheckResult -Name 'LocalDisks' -Action {
    Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' |
        ForEach-Object {
            $freePercent = if ($_.Size -gt 0) {
                [math]::Round(($_.FreeSpace / $_.Size) * 100, 1)
            }
            else {
                $null
            }

            [pscustomobject]@{
                Drive          = $_.DeviceID
                FileSystem     = $_.FileSystem
                SizeGB         = if ($_.Size) {
                    [math]::Round($_.Size / 1GB, 2)
                } else { $null }
                FreeGB         = if ($_.FreeSpace) {
                    [math]::Round($_.FreeSpace / 1GB, 2)
                } else { $null }
                FreePercent    = $freePercent
            }
        }
}

$serviceResult = Get-CheckResult -Name 'SelectedServices' -Action {
    $serviceNames = @('Spooler', 'BITS', 'wuauserv')

    foreach ($serviceName in $serviceNames) {
        $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

        if ($null -eq $service) {
            [pscustomobject]@{
                ServiceName = $serviceName
                Found       = $false
                Status      = 'Not found or access unavailable'
                StartType   = $null
            }
        }
        else {
            [pscustomobject]@{
                ServiceName = $service.Name
                Found       = $true
                Status      = [string]$service.Status
                StartType   = [string]$service.StartType
            }
        }
    }
}

$networkResult = if ($IncludeNetworkDetails) {
    Get-CheckResult -Name 'NetworkConfiguration' -Action {
        Get-NetIPConfiguration |
            Where-Object { $_.IPv4Address -or $_.IPv6Address } |
            ForEach-Object {
                [pscustomobject]@{
                    InterfaceAlias = $_.InterfaceAlias
                    IPv4Address    = @($_.IPv4Address.IPAddress)
                    IPv4Gateway    = @($_.IPv4DefaultGateway.NextHop)
                    DnsServers     = @($_.DnsServer.ServerAddresses)
                }
            }
    }
}
else {
    [pscustomobject]@{
        Name   = 'NetworkConfiguration'
        Status = 'SKIPPED'
        Data   = 'Not collected. Re-run with -IncludeNetworkDetails only when authorized.'
        Error  = $null
    }
}

$report = [pscustomobject]@{
    GeneratedAt = Get-Date
    ComputerName = $env:COMPUTERNAME
    ReadOnly = $true
    OperatingSystem = $osResult
    LocalDisks = $diskResult
    SelectedServices = $serviceResult
    NetworkConfiguration = $networkResult
}

Write-Output $report

<#
EXAMPLE

    .\Get-EndpointTriage.ps1

    .\Get-EndpointTriage.ps1 -IncludeNetworkDetails

Review the output before sharing it. Computer names, drive information,
IP addresses, gateways, and DNS servers may identify an organization or device.
Do not commit unredacted output to a public repository.

Suggested lab validation:
1. Run in a disposable Windows 10/11 VM.
2. Confirm that the script makes no changes.
3. Compare OS, disk, and service results with Windows tools.
4. Run with and without -IncludeNetworkDetails.
5. Record the PowerShell version and any errors.
6. Publish only sanitized output and mark the test as reproduced.
#>
