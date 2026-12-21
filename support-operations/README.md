# Helpdesk Operations Toolkit

A vendor-neutral toolkit for demonstrating the operational discipline expected in IT Support and Service Desk roles.

This is not a ServiceNow, Jira Service Management, or other ITSM deployment. It provides reusable templates and a read-only Windows triage script exercised in a personal Windows environment.

## Contents

- [ITSM ticket template](ITSM-TICKET-TEMPLATE.md): intake, impact, urgency, user communication, troubleshooting, verification, escalation, and closure.
- [Priority and escalation matrix](PRIORITY-AND-ESCALATION.md): a sample decision aid for training; an employer's own policy and SLA always take precedence.
- [PowerShell endpoint triage script](powershell/Get-EndpointTriage.ps1): read-only collection of basic Windows endpoint information.
- [001 — Local Windows endpoint triage](windows/001-local-endpoint-triage.md): initial observed PowerShell 5.1 run with sanitized disk and selected-service findings.
- [002 — VirtualBox network driver event investigation](windows/002-virtualbox-network-driver-event-investigation.md): recurring `VBoxNetLwf` event ID 12 evidence, current driver and adapter state, and investigation limits.
- [003 — Unexpected Windows shutdown investigation](windows/003-unexpected-shutdown-investigation.md): startup/shutdown timeline, Kernel-Power 41 details, and bounded event correlation; root cause remains unknown.

## Script validation status

The PowerShell endpoint triage script has had an initial local run in the author's Windows environment using Windows PowerShell 5.1. The supplied output confirms successful collection of the C: volume and selected service state. Network collection remained skipped, and the OS section was not included in the shared output excerpt. The script is therefore partially validated, not fully validated. The first launch was blocked by the local execution policy; a process-scoped bypass was then used for the current session only. No machine-wide or user-wide execution-policy change is recorded.

The initial run confirmed:
- C: NTFS, 474.72 GB total, 74.61 GB free (15.7%).
- Print Spooler: Running / Automatic.
- BITS: Running / Automatic.
- Windows Update (`wuauserv`): Stopped / Manual.

A stopped service configured for manual start is not, on its own, evidence of a fault. See [001 — Local Windows endpoint triage](windows/001-local-endpoint-triage.md) for the recorded evidence and limitations. The operating-system section was not included in the output excerpt supplied for documentation, so no Windows edition or uptime values are claimed. Further validation of that section and the optional network mode remains open.

## Network-driver investigation status

A separate read-only investigation recorded 12 `VBoxNetLwf` event ID 12 errors at six paired timestamps over seven days. The driver was `Running` when queried, and its network filter binding was enabled on four adapters. The user reported that Radmin VPN is no longer used and OpenVPN is used occasionally for TryHackMe labs. These observations do not establish a root cause or a user-visible network outage. No adapter binding or driver was changed. See [002 — VirtualBox network driver event investigation](windows/002-virtualbox-network-driver-event-investigation.md).

## Unexpected-shutdown investigation status

A read-only review found two Kernel-Power event ID 41 records with corresponding EventLog event ID 6008 entries. The event data contained zero bugcheck codes, and the selected event-correlation windows returned no BugCheck 1001 or WHEA-Logger records. These results do not identify the root cause. The Windows Diagnostics-Performance event query returned no event ID 100 records; a separate log-metadata query failed with an access-denied response, so log availability was not established. No remediation was attempted. See [003 — Unexpected Windows shutdown investigation](windows/003-unexpected-shutdown-investigation.md).

## How to use this toolkit in a portfolio

1. Reproduce a problem in a personal Windows environment or an authorized lab.
2. Open a ticket using the template.
3. Record the impact, urgency, user-facing update, and diagnostic evidence.
4. Run the PowerShell script only after reviewing it and only in your own environment or an authorized one.
5. Explain the output and redact device or network identifiers before publishing.
6. Verify any fix with an independent check.
7. Mark every step honestly as observed, reproduced, simulated, proposed, or not tested.

## Operational boundaries

- Never run scripts on employer devices or networks without authorization.
- The script does not reset passwords, change services, modify network settings, install software, or make remote connections.
- Do not upload unredacted diagnostic output; hostnames, volume details, IP addresses, gateways, DNS servers, and MAC addresses may be sensitive.
- Follow the employer's actual priority model, escalation path, and SLA definitions.
