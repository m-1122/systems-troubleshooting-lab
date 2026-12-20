# Helpdesk Operations Toolkit

A vendor-neutral toolkit for demonstrating the operational discipline expected in IT Support and Service Desk roles.

This is not a ServiceNow, Jira Service Management, or other ITSM deployment. It provides reusable templates and a draft read-only Windows triage script that can be exercised in a personal lab.

## Contents

- [ITSM ticket template](ITSM-TICKET-TEMPLATE.md): intake, impact, urgency, user communication, troubleshooting, verification, escalation, and closure.
- [Priority and escalation matrix](PRIORITY-AND-ESCALATION.md): a sample decision aid for training; an employer's own policy and SLA always take precedence.
- [PowerShell endpoint triage script](powershell/Get-EndpointTriage.ps1): read-only collection of basic Windows endpoint information; draft, not yet validated on this machine.

## How to use this toolkit in a portfolio

1. Reproduce a problem in a Windows lab VM.
2. Open a ticket using the template.
3. Record the impact, urgency, user-facing update, and diagnostic evidence.
4. Run the PowerShell script only after reviewing it and only in your own lab or an authorized environment.
5. Explain the output and redact device or network identifiers before publishing.
6. Verify the fix with an independent check.
7. Mark every step honestly as observed, reproduced, simulated, proposed, or not tested.

## Operational boundaries

- Never run scripts on employer devices or networks without authorization.
- The script does not reset passwords, change services, modify network settings, install software, or make remote connections.
- Do not upload unredacted diagnostic output; hostnames, volume details, IP addresses, and DNS servers may be sensitive.
- Follow the employer's actual priority model, escalation path, and SLA definitions.
