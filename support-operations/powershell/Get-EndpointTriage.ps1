#requires -Version 5.1
<#
.SYNOPSIS
    Collects a read-only Windows endpoint snapshot for authorized helpdesk triage.

.DESCRIPTION
    Collects operating-system, local-disk, selected-service, and optional network
    information. Network collection is excluded by default.

    Disk findings use configurable local triage thresholds. They are indicators
    for investigation, not universal policy or proof of a fault. Service state is
    reported without assuming that every stopped service is unhealthy.

    The script does not change system state, start/stop services, reset accounts,
    modify network settings, install software, or make remote connections.
    Supplying -JsonPath writes a report file to the specified local path.

.PARAMETER IncludeNetworkDetails
    Opts in to collecting interface addresses, gateways, and DNS servers.
    Review and redact this information before sharing a report.

.PARAMETER DiskWarningThresholdPercent
    Report a warning when a fixed local disk has this percentage of free space
    or less. Default: 15.

.PARAMETER DiskCriticalThresholdPercent
    Report a critical finding when a fixed local disk has this percentage of
    free space or less. Default: 5. Must be lower than the warning threshold.

.PARAMETER JsonPath
    Optional path for a JSON report. Existing files are not overwritten.

.EXAMPLE
    .\Get-EndpointTriage.ps1

.EXAMPLE
    .\Get-EndpointTriage.ps1 -DiskWarningThresholdPercent 20 -DiskCriticalThresholdPercent 8

.EXAMPLE
    .\Get-EndpointTriage.ps1 -IncludeNetworkDetails -JsonPath .\endpoint-triage.json

.NOTES
    Script version: 1.1.0
    Validation status: requires execution and review in Windows PowerShell 5.1.
#>

[CmdletBinding()]
param(
    [switch]$IncludeNetworkDetails,

    [ValidateRange(1, 100)]
    [int]$DiskWarningThresholdPercent = 15,

    [ValidateRange(1, 100)]
    [int]$DiskCriticalThresholdPercent = 5,

    [string]$JsonPath
)

if ($DiskCriticalThresholdPercent -ge $DiskWarningThresholdPercent) {
    throw 'DiskCriticalThresholdPercent must be lower than DiskWarningThresholdPercent.'
}

$ErrorActionPreference = 'Stop'

function Invoke-TriageCheck {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [scriptblock]$Action
    )

    try {
        $data = @($Action.Invoke())

        if ($data.Count -eq 0) {
            return [pscustomobject]@{
                Name   = $Name
                Status = 'WARNING'
                Data   = @()
                Error  = 'The command completed but returned no data.'
            }
        }

        $payload = if ($data.Count -eq 1) { $data[0] } else { $data }

        [pscustomobject]@{
            Name   = $Name
            Status = 'OK'
            Data   = $payload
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

$osResult = Invoke-TriageCheck -Name 'OperatingSystem' -Action {
    $os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop | Select-Object -First 1

    if ($null -eq $os) {
        throw 'Win32_OperatingSystem returned no data.'
    }

    if ($null -eq $os.LastBootUpTime) {
        throw 'Win32_OperatingSystem did not return LastBootUpTime.'
    }

    $uptime = New-TimeSpan -Start $os.LastBootUpTime -End (Get-Date)

    [pscustomobject]@{
        Caption      = $os.Caption
        Version      = $os.Version
        BuildNumber  = $os.BuildNumber
        LastBoot     = $os.LastBootUpTime
        UptimeHours  = [math]::Round($uptime.TotalHours, 1)
        Architecture = $os.OSArchitecture
    }
}

$diskResult = Invoke-TriageCheck -Name 'LocalDisks' -Action {
    Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop |
        ForEach-Object {
            $sizeBytes = $_.Size
            $freeBytes = $_.FreeSpace

            $freePercent = if (
                $null -ne $sizeBytes -and
                [double]$sizeBytes -gt 0 -and
                $null -ne $freeBytes
            ) {
                [math]::Round(([double]$freeBytes / [double]$sizeBytes) * 100, 1)
            }
            else {
                $null
            }

            [pscustomobject]@{
                Drive       = $_.DeviceID
                FileSystem  = $_.FileSystem
                SizeGB      = if ($null -ne $sizeBytes) {
                    [math]::Round(([double]$sizeBytes / 1GB), 2)
                } else {
                    $null
                }
                FreeGB      = if ($null -ne $freeBytes) {
                    [math]::Round(([double]$freeBytes / 1GB), 2)
                } else {
                    $null
                }
                FreePercent = $freePercent
            }
        }
}

$serviceResult = Invoke-TriageCheck -Name 'SelectedServices' -Action {
    $serviceNames = @('Spooler', 'BITS', 'wuauserv')

    foreach ($serviceName in $serviceNames) {
        $filter = "Name='$serviceName'"
        $service = Get-CimInstance -ClassName Win32_Service -Filter $filter -ErrorAction Stop | Select-Object -First 1

        if ($null -eq $service) {
            [pscustomobject]@{
                ServiceName = $serviceName
                Found       = $false
                State       = 'Not found'
                StartType   = $null
            }
        }
        else {
            [pscustomobject]@{
                ServiceName = $service.Name
                Found       = $true
                State       = [string]$service.State
                StartType   = [string]$service.StartMode
            }
        }
    }
}

if ($IncludeNetworkDetails) {
    $networkResult = Invoke-TriageCheck -Name 'NetworkConfiguration' -Action {
        $networkCommand = Get-Command -Name Get-NetIPConfiguration -ErrorAction Stop
        if ($null -eq $networkCommand) {
            throw 'Get-NetIPConfiguration is unavailable on this system.'
        }

        Get-NetIPConfiguration -ErrorAction Stop |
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
    $networkResult = [pscustomobject]@{
        Name   = 'NetworkConfiguration'
        Status = 'SKIPPED'
        Data   = 'Not collected. Use -IncludeNetworkDetails only when authorized.'
        Error  = $null
    }
}

$findings = New-Object 'System.Collections.Generic.List[object]'

foreach ($check in @($osResult, $diskResult, $serviceResult, $networkResult)) {
    if ($check.Status -eq 'ERROR') {
        $findings.Add([pscustomobject]@{
            Severity = 'ERROR'
            Area     = $check.Name
            Code     = 'COLLECTION_FAILED'
            Message  = "The $($check.Name) collection did not complete."
            Evidence = $check.Error
            NextStep = 'Check the error, permissions, and command availability; then retry the affected collection.'
        })
    }
    elseif ($check.Status -eq 'WARNING') {
        $findings.Add([pscustomobject]@{
            Severity = 'WARNING'
            Area     = $check.Name
            Code     = 'NO_DATA_RETURNED'
            Message  = "The $($check.Name) command returned no data."
            Evidence = $check.Error
            NextStep = 'Confirm that the relevant device or subsystem is present and that the query is supported.'
        })
    }
}

foreach ($disk in @($diskResult.Data)) {
    if ($null -eq $disk) {
        continue
    }

    if ($null -eq $disk.FreePercent) {
        $findings.Add([pscustomobject]@{
            Severity = 'WARNING'
            Area     = 'LocalDisks'
            Code     = 'INCOMPLETE_DISK_METRICS'
            Message  = "Drive $($disk.Drive) did not return enough capacity data for a free-space calculation."
            Evidence = 'Size or FreeSpace was missing, or the reported size was zero.'
            NextStep = 'Check the volume state and confirm that Windows can query its capacity.'
        })
        continue
    }

    if ([double]$disk.FreePercent -le $DiskCriticalThresholdPercent) {
        $findings.Add([pscustomobject]@{
            Severity = 'CRITICAL'
            Area     = 'LocalDisks'
            Code     = 'LOW_DISK_SPACE'
            Message  = "Drive $($disk.Drive) is at or below the critical free-space threshold."
            Evidence = "$($disk.FreePercent)% free; threshold: $DiskCriticalThresholdPercent%."
            NextStep = 'Check disk usage and approved retention/cleanup options before making changes.'
        })
    }
    elseif ([double]$disk.FreePercent -le $DiskWarningThresholdPercent) {
        $findings.Add([pscustomobject]@{
            Severity = 'WARNING'
            Area     = 'LocalDisks'
            Code     = 'LOW_DISK_SPACE'
            Message  = "Drive $($disk.Drive) is at or below the warning free-space threshold."
            Evidence = "$($disk.FreePercent)% free; threshold: $DiskWarningThresholdPercent%."
            NextStep = 'Review disk usage and monitor capacity; follow local storage policy.'
        })
    }
}

$overallStatus = 'OK'
$severityOrder = @('ERROR', 'CRITICAL', 'WARNING')
foreach ($severity in $severityOrder) {
    if (@($findings | Where-Object { $_.Severity -eq $severity }).Count -gt 0) {
        $overallStatus = $severity
        break
    }
}

$report = [pscustomobject]@{
    ScriptName        = 'Get-EndpointTriage'
    ScriptVersion     = '1.1.0'
    SchemaVersion     = '1.0'
    GeneratedAt       = (Get-Date).ToString('o')
    ComputerName      = $env:COMPUTERNAME
    PowerShellVersion = $PSVersionTable.PSVersion.ToString()
    ReadOnly          = $true
    DiskThresholds    = [pscustomobject]@{
        WarningPercent  = $DiskWarningThresholdPercent
        CriticalPercent = $DiskCriticalThresholdPercent
    }
    Summary           = [pscustomobject]@{
        OverallStatus = $overallStatus
        FindingCount  = $findings.Count
        Note          = 'This is a triage snapshot, not a complete endpoint health or security assessment.'
    }
    Findings          = @($findings.ToArray())
    OperatingSystem   = $osResult
    LocalDisks        = $diskResult
    SelectedServices  = $serviceResult
    NetworkConfiguration = $networkResult
    JsonExportPath    = $null
}

if (-not [string]::IsNullOrWhiteSpace($JsonPath)) {
    $resolvedJsonPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($JsonPath)
    $parentDirectory = Split-Path -Path $resolvedJsonPath -Parent

    if (-not (Test-Path -LiteralPath $parentDirectory -PathType Container)) {
        throw "The JSON report directory does not exist: $parentDirectory"
    }

    if (Test-Path -LiteralPath $resolvedJsonPath) {
        throw "The JSON report already exists; refusing to overwrite it: $resolvedJsonPath"
    }

    $report.JsonExportPath = $resolvedJsonPath
    $json = $report | ConvertTo-Json -Depth 8
    Set-Content -LiteralPath $resolvedJsonPath -Value $json -Encoding UTF8 -ErrorAction Stop
}

Write-Output $report
