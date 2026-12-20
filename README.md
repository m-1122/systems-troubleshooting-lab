# Systems Troubleshooting & Security Operations Portfolio

A practical portfolio for **IT Support / Service Desk L1**, with a progression toward **Endpoint & Identity Security** and first-line security operations.

The repository demonstrates technical troubleshooting, identity administration in a test tenant, security analysis exercises, and evidence-led user support. It is organized into two distinct work areas: technical support tickets and a defensive security lab.

## Portfolio at a glance

| Work area | What it demonstrates | Contents |
|---|---|---|
| [IT Support & Troubleshooting](tickets/) | Windows/Linux troubleshooting, services, permissions, networking, Entra ID administration, audit evidence | 13 documented tickets |
| [Security Analysis & Human Factors](security-lab/README.md) | Phishing triage, social-engineering analysis, identity security, user communication, escalation | Synthetic case studies and proposed runbooks |
| [Helpdesk Operations Toolkit](support-operations/README.md) | Ticket lifecycle, priority, escalation, and draft read-only PowerShell diagnostics | Templates and a script to validate in a lab |\n| [2027 Employer Alignment Review](research/2027-employer-alignment-review.md) | Evidence-based comparison with Polish IT Support and junior security vacancies | Dated market snapshot and skills roadmap |

## Target role

**IT Support / Service Desk L1 with endpoint and identity-security awareness.**

The portfolio is designed to show a support analyst who can:
- Diagnose user and system problems methodically.
- Explain technical issues in clear language.
- Handle identity-related requests with verification and least privilege.
- Preserve evidence and document actions.
- Recognize suspicious user, email, endpoint, and identity activity.
- Follow runbooks, respect authorization boundaries, and escalate accurately.

This is a portfolio direction, not a claim of production experience in every product listed.

## IT Support & Troubleshooting

The tickets cover Ubuntu/Linux, Windows, WSL, networking, service troubleshooting, and Microsoft Entra ID.

| Number | Topic | System | Evidence |
|---:|---|---|---|
| 001 | Local and remote SSH access | Ubuntu / Windows | SSH connectivity and VirtualBox/Tailscale access |
| 002 | Ubuntu file read permissions | Ubuntu | Linux file permissions |
| 003 | Windows file write permissions | Windows | Windows ACLs |
| 004 | Stopped web service | Ubuntu | systemd service state and logs |
| 005 | Incorrect local host mapping | Ubuntu | Name resolution |
| 006 | Low Windows disk space preventing WSL swap creation | Windows / WSL | Disk troubleshooting |
| 007 | Web-service port conflict | Ubuntu | Listening ports and process checks |
| 008 | Incorrect systemd executable path | Ubuntu | Service configuration |
| 009 | Nonexistent service account | Ubuntu | systemd user configuration |
| 010 | Inode exhaustion with free data space | Ubuntu | Disk blocks versus inode capacity |
| 011 | High-CPU process | Ubuntu / WSL | Process diagnosis and termination |
| 012 | Entra ID password reset and audit verification | Microsoft Entra ID | Password-reset audit evidence |
| 013 | Helpdesk role, session revocation, and cleanup | Microsoft Entra ID | Least privilege and audit evidence |

[Browse all troubleshooting tickets](tickets/)

## Security Analysis & Human Factors

The security work is intentionally separate from tickets. It focuses on how a helpdesk analyst receives a report, assesses evidence, supports a user, and hands an incident to the right team.

| Area | Evidence in this repository |
|---|---|
| Phishing analysis | Synthetic email analysis and enterprise phishing triage runbook |
| Social engineering | Helpdesk impersonation and MFA-fatigue tabletop scenarios |
| Identity security | Proposed read-only suspicious sign-in investigation and KQL example |
| Incident response | First-line response when a user clicked a suspicious link |
| Human factors | Cognitive ergonomics, non-blaming communication, checklists, and escalation controls |

[Open the Security Lab](security-lab/README.md) · [Helpdesk Operations Toolkit](support-operations/README.md) · [Evidence and quality standard](security-lab/METHODOLOGY.md)

## Evidence integrity

The repository distinguishes between different levels of work:

- **Demonstrated in own lab:** actions and outputs documented from a controlled environment.
- **Reproduced:** a fault or configuration was recreated with repeatable steps.
- **Simulated/tabletop:** a fictional scenario used to demonstrate reasoning and response.
- **Proposed/not executed:** a runbook or query design that has not been run.
- **Not tested:** a result that has not been independently verified.

Synthetic scenarios are not presented as live incidents. Proposed runbooks are not presented as hands-on experience with production Microsoft Defender, Intune, ServiceNow, or Sentinel.

## Skills and tools represented

- Linux: SSH, permissions, systemd, journal logs, process and disk troubleshooting.
- Windows: file permissions and WSL; a draft read-only PowerShell endpoint snapshot is provided but has not yet been validated in the lab.
- Networking: local name resolution, ports, and connectivity checks.
- Identity: Microsoft Entra ID password reset, role assignment, session revocation, and audit-log review in a test tenant.
- Security analysis: sender and domain review, email authentication concepts, phishing indicators, MFA fatigue, identity triage, and incident handoff.
- Operations: structured tickets, evidence handling, verification, limitations, and escalation.

## Current development priorities

1. Build more Windows 11 and Microsoft 365 end-user support cases.
2. Validate the draft read-only PowerShell diagnostic in a Windows VM and add sanitized sample output.
3. Exercise ticket lifecycle concepts: impact, urgency, priority, user updates, SLA awareness, and closure.
4. Gain authorized hands-on exposure to Intune and Microsoft Defender in a lab.
5. Exercise identity and security log analysis before positioning for SOC L1 roles.

## Lab setup

- Ubuntu-lab is named as the environment in several Ubuntu tickets.
- The test web service is described as a Python HTTP server bound to 127.0.0.1:8080.
- Ticket 001 describes VirtualBox NAT forwarding from Windows 127.0.0.1:2222 to Ubuntu port 22, and remote access through Tailscale.
- Ticket 010 uses an isolated, loop-mounted ext4 image for the inode exercise.
- Ticket 006 describes launching Ubuntu in WSL on a Windows host.
- Ticket 011 was run in Ubuntu under WSL.

## Contact and review

This repository is a learning and demonstration portfolio. All future case studies should follow the [Security Lab Methodology](security-lab/METHODOLOGY.md), protect private information, and distinguish observed evidence from simulation or proposal.
