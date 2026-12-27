# IT Support Operations Toolkit

A vendor-neutral toolkit for demonstrating the operational discipline expected in IT Support and Service Desk roles.

This is not a ServiceNow, Jira Service Management, or other ITSM deployment. It provides reusable templates, a read-only Windows endpoint collection script, and test coverage for the script's report contract.

## Contents

- [ITSM ticket template](ITSM-TICKET-TEMPLATE.md): intake, impact, urgency, user communication, troubleshooting, verification, escalation, and closure.
- [Priority and escalation matrix](PRIORITY-AND-ESCALATION.md): a sample decision aid for training; an employer's own policy and SLA always take precedence.
- [PowerShell endpoint triage script](powershell/Get-EndpointTriage.ps1): read-only collection, configurable disk thresholds, structured findings, and optional JSON export.
- [Pester tests](powershell/tests/Get-EndpointTriage.Tests.ps1): tests for report structure, zero-byte free-space handling, collection failures, parameter validation, and JSON export safety.
- [001 — Local Windows endpoint triage](windows/001-local-endpoint-triage.md): initial observed PowerShell 5.1 run with sanitized disk and selected-service findings.
- [002 — VirtualBox network driver event investigation](windows/002-virtualbox-network-driver-event-investigation.md): recurring VBoxNetLwf event ID 12 evidence, current driver and adapter state, and investigation limits.
- [003 — Unexpected Windows shutdown investigation](windows/003-unexpected-shutdown-investigation.md): startup/shutdown timeline, Kernel-Power 41 details, and bounded event correlation; root cause remains unknown.
- [004 — Failed-logon Event ID 4625 triage](windows/004-failed-logon-event-triage.md): observed personal-lab investigation, limited collector validation, evidence boundaries, privacy rules, and L1 escalation; root cause not confirmed.
- [Failed-logon PowerShell collector](powershell/Get-FailedLogonTriage.ps1): read-only local query for recent Security Event ID 4625 records; limited local Windows PowerShell 5.1 validation completed (see Windows Operations 004).

## Endpoint triage script: version 1.1.0

Version 1.1.0 improves the reliability and usefulness of the report:

- Missing or empty command results are reported as WARNING or ERROR instead of silently appearing as successful collection.
- Zero bytes of free disk space remain a numeric zero, not a null value.
- Disk free-space findings use configurable warning and critical thresholds (defaults: 15% and 5%).
- The report includes script/schema versions, collection time, PowerShell version, summary status, findings, evidence, and suggested next checks.
- Network details remain opt-in with -IncludeNetworkDetails.
- Optional JSON export uses an explicit path and refuses to overwrite an existing file.
- Selected service state is reported as evidence only. A stopped service is not automatically classified as a fault.

The disk thresholds are generic triage defaults, not a universal corporate policy or an automatic diagnosis. An organization may define different limits. A low-space finding prompts investigation; it does not authorize cleanup or deletion.

### Current validation status

**Version 1.1.0 has passed its Pester tests and completed a live base-mode run on the author's Windows host.** The Pester 6.3.0 suite ran under Windows PowerShell 5.1 with 6 passed, 0 failed, and 0 skipped. The live base-mode run successfully returned OS, disk, and selected-service data; the network section remained SKIPPED. The live summary was OK with zero findings. Details and evidence are recorded in [001 — Local Windows endpoint triage](windows/001-local-endpoint-triage.md).

The earlier run used Windows PowerShell 5.1. The first launch was blocked by the local execution policy; a process-scoped bypass was then used for that session only. No machine-wide or user-wide execution-policy change is recorded.

### Run the Pester tests

The test suite targets Pester 6 or later and runs on Windows PowerShell 5.1. Windows includes an older Pester 3.4.0; install the current version side by side from an elevated or current-user PowerShell session:

    Install-Module -Name Pester -Scope CurrentUser -Force -SkipPublisherCheck

Open a new PowerShell session (or unload any already imported Pester module), then verify the loaded version and run the tests from the repository root:

    Import-Module Pester -MinimumVersion 6.0.0 -Force
    Get-Module Pester | Select-Object Name, Version, Path
    Invoke-Pester -Path .\support-operations\powershell\tests\Get-EndpointTriage.Tests.ps1 -Output Detailed

The tests use mocked CIM responses; they do not depend on the machine's actual disk capacity or service states. They do not execute the optional network collection. A separate live base-mode run on Windows PowerShell 5.1 succeeded; optional live network collection and a separate live JSON-export check remain unverified.

**Latest test evidence:** the suite was executed by the author in Windows PowerShell 5.1 with Pester 6.3.0. Result: 6 passed, 0 failed, 0 skipped. A live version 1.1.0 base-mode run also returned OS, disk, and service data with OverallStatus OK, FindingCount 0, and network status SKIPPED. The optional network mode and a separate live JSON export remain unverified.

### Run a local triage

Review the script before running it, then use an authorized local Windows endpoint:

    $report = .\support-operations\powershell\Get-EndpointTriage.ps1
    $report.Summary | Format-List
    $report.Findings | Format-Table -AutoSize
    $report.OperatingSystem | Format-List

To request a JSON report, supply a new path. Existing files are intentionally not overwritten:

    $jsonPath = Join-Path $env:TEMP ("endpoint-triage-" + [guid]::NewGuid().ToString("N") + ".json")
    $report = .\support-operations\powershell\Get-EndpointTriage.ps1 -JsonPath $jsonPath

Network data is not collected by default. Only use -IncludeNetworkDetails when the collection is authorized and there is a specific troubleshooting need.

## Failed-logon investigation: Event ID 4625

The new Windows Operations 004 case focuses on a common L1 symptom: a user cannot sign in. The collector reads existing Security log records only; it does not enable auditing, change account settings, reset passwords, or make remote connections. Limited local Windows PowerShell 5.1 validation is complete: syntax parsing passed, three existing records were returned in a 72-hour query, invalid zero values were rejected for both parameters, and the no-match path produced its expected verbose message. This is not a Pester suite, CI run, or production validation. The investigation's root cause remains unconfirmed.

The presence of Event ID 4625 confirms a failed logon attempt was recorded on the computer that processed the attempt. It does not, by itself, prove malicious activity or identify the root cause. Interpret the status/substatus, logon type, timestamp, target account, workstation, and source address together. No matching records do not prove that no failures occurred: auditing may not be enabled, the event may be on another computer, or the selected time window may not include it.

References: [Microsoft Event ID 4625](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625), [Audit Logon policy](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/audit-logon), and [PowerShell Get-WinEvent](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent).

Before publishing evidence, replace usernames, domain names, hostnames, and IP addresses with synthetic values. Do not publish raw Security log exports.

## Network-driver investigation status

A separate read-only investigation recorded 12 VBoxNetLwf event ID 12 errors at six paired timestamps over seven days. The driver was Running when queried, and its network filter binding was enabled on four adapters. The user reported that Radmin VPN is no longer used and OpenVPN is used occasionally for TryHackMe labs. These observations do not establish a root cause or a user-visible network outage. No adapter binding or driver was changed. See [002 — VirtualBox network driver event investigation](windows/002-virtualbox-network-driver-event-investigation.md).

## Unexpected-shutdown investigation status

A read-only review found two Kernel-Power event ID 41 records with corresponding EventLog event ID 6008 entries. The event data contained zero bugcheck codes, and the selected event-correlation windows returned no BugCheck 1001 or WHEA-Logger records. These results do not identify the root cause. The Windows Diagnostics-Performance event query returned no event ID 100 records; a separate log-metadata query failed with an access-denied response, so log availability was not established. The initial event-log review was read-only. A later follow-up documented preventive power-setting changes in the case report; these changes do not establish that the root cause of both shutdowns was resolved. See [003 — Unexpected Windows shutdown investigation](windows/003-unexpected-shutdown-investigation.md).

## How to use this toolkit in a portfolio

1. Reproduce a problem in a personal Windows environment or an authorized lab.
2. Open a ticket using the template.
3. Record the impact, urgency, user-facing update, and diagnostic evidence.
4. Review the script and run it only in your own environment or an authorized one.
5. Explain the output and redact device or network identifiers before publishing.
6. Verify any fix with an independent check.
7. Mark every step honestly as observed, reproduced, simulated, proposed, or not tested.

## Operational boundaries

- Never run scripts on employer devices or networks without authorization.
- The script does not reset passwords, change services, modify network settings, install software, or make remote connections.
- JSON export writes a report file to the explicitly supplied path; it does not change Windows configuration.
- Do not upload unredacted diagnostic output; hostnames, volume details, IP addresses, gateways, DNS servers, and MAC addresses may be sensitive.
- Follow the employer's actual priority model, escalation path, and SLA definitions.
