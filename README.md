# IT Support L1 & Windows Troubleshooting Lab

A hands-on portfolio for **Junior IT Support, IT Support L1, Service Desk L1, and Helpdesk** roles.

The central focus is practical Windows and endpoint troubleshooting, structured diagnostics, evidence collection, Microsoft identity fundamentals, and user support. Linux operations and security analysis provide additional technical breadth without replacing the main IT Support focus.

## Start here

| Area | What you can review |
|---|---|
| [IT Support Operations Toolkit](support-operations/README.md) | ITSM templates, priority/escalation guidance, Windows endpoint triage, and Pester test coverage |
| [Microsoft 365 Support Lab](microsoft-365-lab/README.md) | Standalone Microsoft 365 user-support exercises, including verified Exchange Online bidirectional mail flow |
| [Windows Operations](support-operations/windows/) | Four documented Windows investigations covering endpoint health, network-driver events, unexpected shutdowns, and failed sign-ins |
| [IT Support tickets](tickets/) | 13 documented Windows, Linux, WSL, networking, and Entra ID lab cases |
| [Security Analysis & Human Factors](security-lab/README.md) | Phishing, social engineering, identity triage, incident response, and user communication |
| [Linux Operations Lab](linux-operations/README.md) | Linux troubleshooting evidence, three executed triage reports, and a read-only helper script |
| [2027 Employer Alignment Review](research/2027-employer-alignment-review.md) | Dated comparison with Polish IT Support and junior Linux/security job requirements |

## Selected practical work

| Case | What it demonstrates | Evidence |
|---|---|---|
| [Windows Operations 001 — Local endpoint triage](support-operations/windows/001-local-endpoint-triage.md) | Windows PowerShell endpoint snapshot, disk thresholds, selected services, and evidence limitations | Pester 6.3.0: 6/6 passed; live Windows PowerShell 5.1 base-mode run successful; network skipped |
| [Windows Operations 003 — Unexpected shutdown investigation](support-operations/windows/003-unexpected-shutdown-investigation.md) | Startup/shutdown timeline, Kernel-Power 41 details, and bounded event correlation | Two unexpected shutdown reports; root cause unknown |
| [Windows Operations 004 — Failed sign-in diagnosis](support-operations/windows/004-failed-logon-event-triage.md) | Windows Security Event ID 4625, read-only PowerShell collection, evidence-based L1 diagnosis, and escalation | Three observed events; limited local PowerShell 5.1 validation; root cause not confirmed |
| [Windows Operations 002 — VirtualBox network driver investigation](support-operations/windows/002-virtualbox-network-driver-event-investigation.md) | Repeated driver event analysis, network adapter bindings, and evidence-based limitations | 12 events across six paired timestamps; root cause not established |
| [012 — Entra ID password reset](tickets/012-entra-password-reset-audit-log.md) | Identity administration and audit-log verification in a test tenant | Lab exercise; limitations documented |
| [013 — Entra ID role and session revocation](tickets/013-entra-helpdesk-role-and-revoke-sessions.md) | Least privilege, session response, audit evidence, and cleanup | Lab exercise; limitations documented |
| [Exchange Online — Bidirectional mail-flow validation](microsoft-365-lab/001-exchange-online-bidirectional-mail-flow-validation.md) | Controlled external send-and-reply test between a Microsoft 365 mailbox and Gmail | Both directions observed; screenshots reviewed, not published because they contain account identifiers |
| [004 — Stopped Ubuntu web service](tickets/004-ubuntu-stopped-web-service.md) | Service state, systemd, logs, and functional verification | Reproduced in personal lab |
| [007 — Web-service port conflict](tickets/007-ubuntu-web-service-port-conflict.md) | Listening ports, process identification, and service troubleshooting | Reproduced in personal lab |
| [010 — Inode exhaustion](tickets/010-ubuntu-no-space-left-inode-exhaustion.md) | Distinguishing filesystem capacity from inode exhaustion | Reproduced in personal lab |
| [011 — High CPU process](tickets/011-ubuntu-high-cpu-runaway-process.md) | Process diagnosis and controlled termination | Reproduced in personal lab |
| [Linux Operations 001 — Base triage](linux-operations/001-read-only-ubuntu-triage.md) | Read-only OS, filesystem, inode, and process snapshot | Executed in Ubuntu 24.04.3 LTS |
| [Linux Operations 002 — systemd and endpoint check](linux-operations/002-testweb-systemd-status-check.md) | Diagnosed stopped service, verified HTTP recovery, and restored stopped state | HTTP 200 OK during test; inactive after cleanup |
| [Linux Operations 003 — Network triage](linux-operations/003-read-only-network-triage.md) | Interface state, routes, listening sockets, and service state | Optional network mode executed; private details sanitized |

[Browse all 13 support tickets](tickets/)

## Competencies represented

### Windows and endpoint support
- Windows PowerShell endpoint inventory: local disk capacity and selected service state.
- Windows file permissions and WSL-related troubleshooting.
- Windows Security Event ID 4625 collection and bounded event-log investigation.
- Structured technical documentation: symptoms, diagnostic steps, evidence, cause, remediation, verification, and limitations.

### Microsoft 365 and identity fundamentals
- Microsoft 365 test-user and license readiness checks, MFA checks, and Outlook on the web mailbox access in a personal lab.
- Exchange Online external send-and-reply validation between the test mailbox and Gmail; scope and limitations are documented separately in [Microsoft 365 Support Lab](microsoft-365-lab/README.md).
- Microsoft Entra ID password-reset and role-management exercises, with audit-log review in a test tenant.
- Helpdesk identity-verification principles, least-privilege awareness, and session-response exercises.

### Networking and Linux operations
- Linux SSH access, file permissions, systemd services, journal logs, name resolution, listening ports, filesystem/inode checks, network interface and route inspection, and process troubleshooting.
- Network adapter and driver-event investigation in a Windows lab.

### Security analysis and human factors
- Synthetic phishing-email analysis and social-engineering tabletop cases.
- MFA-fatigue awareness, first-line incident intake, evidence preservation, escalation, and non-blaming user communication.
- Human-factors controls such as checklists, clear handoffs, and reducing cognitive load.

### Tools and validation status
- [Windows endpoint triage script](support-operations/powershell/Get-EndpointTriage.ps1): version 1.1.0 passed six Pester tests and a live Windows PowerShell 5.1 base-mode run. Optional live network collection and a separate live JSON-export check remain unverified. [Read the evidence and limitations](support-operations/windows/001-local-endpoint-triage.md).
- [Failed-logon triage script](support-operations/powershell/Get-FailedLogonTriage.ps1): read-only collector for Security Event ID 4625. Limited local Windows PowerShell 5.1 validation passed (syntax, retrieval of three existing records, parameter rejection, and no-match handling). This is not Pester, CI, or production validation; the root cause remains unconfirmed. See [Windows Operations 004](support-operations/windows/004-failed-logon-event-triage.md).
- [Linux read-only triage script](linux-operations/scripts/linux-triage.sh): base mode executed successfully; optional --service testweb mode executed twice; optional --include-network mode executed successfully. The lab included a stopped-service diagnosis, a successful local HTTP 200 OK check after starting the test service, a final stop with inactive and failed endpoint connection, and sanitized network/socket collection. [Read base-mode evidence](linux-operations/001-read-only-ubuntu-triage.md), [service/endpoint evidence](linux-operations/002-testweb-systemd-status-check.md), and [network evidence](linux-operations/003-read-only-network-triage.md).

### Not claimed as hands-on experience
Docker, Ansible, MySQL administration, Nginx/HAProxy, enterprise monitoring, Intune, Microsoft Defender, ServiceNow, and SIEM platforms are learning targets unless a future case explicitly documents an authorized test.

## Learning and credentials

Microsoft Learn self-paced modules are useful free training, but module completion does not award a formal Microsoft certification. Modules can add achievements to a Learn profile; learning paths may add trophies. A formal Microsoft credential requires its separate assessment or certification exam. See the [Microsoft Learn FAQ](https://learn.microsoft.com/en-us/training/support/faq) before presenting any achievement as a certification.

## How to read the evidence

This repository separates:
- **Reproduced:** a fault or configuration was recreated in a personal lab.
- **Observed:** evidence captured directly from an authorized environment.
- **Simulated/tabletop:** fictional scenario used to demonstrate reasoning.
- **Proposed:** runbook, query, or script not yet executed.
- **Not tested:** outcome not independently verified.

A simulated case is not presented as a real incident. Lab exercises are labelled as reproduced in a personal or authorized environment; observed personal-device incidents are identified separately. No production employment experience is implied by personal lab work.

## Current development priorities

1. Keep Windows Operations 004 evidence sanitized and bounded; investigate further only if new evidence or a defined support scenario justifies it. The current root cause remains unconfirmed.
2. Apply for IT Support L1 / Service Desk L1 roles now; do not wait for every learning item to be finished.
3. Work through selected free Microsoft Learn material for Windows client support, Microsoft 365, Entra ID, and endpoint fundamentals. Treat Learn achievements as training evidence, not formal certification.
4. Finish the remaining optional validation for endpoint triage script 1.1.0: live JSON export and network collection only when there is a specific authorized need.
5. Add further portfolio work only when it maps to recurring requirements in target vacancies.

## Repository structure

- [tickets/](tickets/) — technical support incidents and troubleshooting exercises.
- [linux-operations/](linux-operations/) — Linux operations index, case template, and read-only helper script.
- [support-operations/](support-operations/) — ITSM process templates, PowerShell helper and tests, and Windows triage evidence.
- [microsoft-365-lab/](microsoft-365-lab/) — standalone Microsoft 365 support exercises and Exchange Online validation.
- [security-lab/](security-lab/) — defensive security, social engineering, identity security, and human factors.
- [research/](research/) — dated employer and skills research for the Polish market.

All demonstrations are performed in personal or authorized lab environments. Sensitive identifiers, credentials, tokens, and private infrastructure details must not be published.
