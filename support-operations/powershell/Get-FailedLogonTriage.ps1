#requires -Version 5.1
<#
.SYNOPSIS
    Reads recent Windows Security Event ID 4625 records for local helpdesk triage.

.DESCRIPTION
    Collects selected fields from existing failed-logon events in the local
    Security event log. This script is read-only: it does not enable auditing,
    change account settings, reset passwords, or connect to remote computers.

    Event records can contain usernames, domain names, workstation names, and
    IP addresses. Review and sanitize the output before sharing it.

.PARAMETER HoursBack
    Number of hours to look back. Valid range: 1 to 720. Default: 24.

.PARAMETER MaxEvents
    Maximum number of matching records to return. Valid range: 1 to 1000.
    Default: 100.

.EXAMPLE
    .\Get-FailedLogonTriage.ps1

.EXAMPLE
    .\Get-FailedLogonTriage.ps1 -HoursBack 48 -MaxEvents 200

.NOTES
    Script version: 0.1.0
    Status: locally tested in Windows PowerShell 5.1; limited functional validation completed (syntax, event retrieval, parameter validation, and no-match handling).
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 720)]
    [int]$HoursBack = 24,

    [ValidateRange(1, 1000)]
    [int]$MaxEvents = 100
)

$ErrorActionPreference = 'Stop'

function ConvertFrom-FailedLogonEvent {
    param(
        [Parameter(Mandatory = $true)]
        [System.Diagnostics.Eventing.Reader.EventRecord]$Event
    )

    [xml]$eventXml = $Event.ToXml()
    $eventData = @{}

    foreach ($node in @($eventXml.Event.EventData.Data)) {
        $fieldName = [string]$node.GetAttribute('Name')

        if (-not [string]::IsNullOrWhiteSpace($fieldName)) {
            $eventData[$fieldName] = [string]$node.InnerText
        }
    }

    $logonType = [string]$eventData['LogonType']
    $logonTypeDescription = switch ($logonType) {
        '2'  { 'Interactive' }
        '3'  { 'Network' }
        '4'  { 'Batch' }
        '5'  { 'Service' }
        '7'  { 'Unlock' }
        '8'  { 'NetworkCleartext' }
        '9'  { 'NewCredentials' }
        '10' { 'RemoteInteractive' }
        '11' { 'CachedInteractive' }
        default { 'Other or unknown' }
    }

    [pscustomobject]@{
        EventTime                 = $Event.TimeCreated.ToString('o')
        RecordId                  = $Event.RecordId
        Computer                  = $Event.MachineName
        TargetUserName            = $eventData['TargetUserName']
        TargetDomainName          = $eventData['TargetDomainName']
        LogonType                 = $logonType
        LogonTypeDescription      = $logonTypeDescription
        Status                    = $eventData['Status']
        SubStatus                 = $eventData['SubStatus']
        FailureReason             = $eventData['FailureReason']
        WorkstationName           = $eventData['WorkstationName']
        IpAddress                 = $eventData['IpAddress']
        IpPort                    = $eventData['IpPort']
        AuthenticationPackageName = $eventData['AuthenticationPackageName']
        LogonProcessName          = $eventData['LogonProcessName']
        ProcessName               = $eventData['ProcessName']
    }
}

$filter = @{
    LogName   = 'Security'
    Id        = 4625
    StartTime = (Get-Date).AddHours(-$HoursBack)
}

try {
    $events = @(Get-WinEvent -FilterHashtable $filter -MaxEvents $MaxEvents -ErrorAction Stop)
}
catch {
    if ($_.FullyQualifiedErrorId -like '*NoMatchingEventsFound*') {
        Write-Verbose "No Event ID 4625 records were found in the last $HoursBack hour(s)."
        return
    }

    throw "Unable to read the local Security log. Check event-log permissions and log availability. Details: $($_.Exception.Message)"
}

foreach ($event in $events) {
    ConvertFrom-FailedLogonEvent -Event $event
}
