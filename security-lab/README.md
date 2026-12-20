# Security Analysis & Human Factors Lab

A defensive security portfolio focused on phishing analysis, social engineering awareness, identity security, and helpdesk incident response.

This lab complements the repository's Windows/Linux troubleshooting tickets. It is intentionally kept separate from `tickets/`: the tickets document technical support incidents, while this section documents security analysis and human-factor scenarios.

## Scope

| Area | Focus |
|---|---|
| Phishing analysis | Email structure, sender and domain checks, URLs, attachments, and authentication results |
| Social engineering | Impersonation, pretexting, urgency, authority, and safe identity verification |
| Identity security | MFA fatigue, suspicious sign-ins, password-reset controls, and session response |
| Incident response | User reporting, evidence preservation, containment, escalation, and communication |

## Cases

| Area | Case | Status |
|---|---|---|
| Phishing analysis | [001 — Simulated phishing email analysis](phishing-analysis/001-simulated-phishing-email-analysis.md) | Completed — synthetic tabletop |
| Social engineering | [001 — Simulated helpdesk impersonation](social-engineering/001-simulated-helpdesk-impersonation.md) | Completed — synthetic tabletop |
| Identity security | MFA fatigue and suspicious sign-in report | Planned |
| Incident response | User clicked a suspicious link: helpdesk response | Planned |

## Method

Each completed case distinguishes clearly between:

- **Scenario:** a simulated or observed situation.
- **Evidence:** the exact artifacts available for review.
- **Analysis:** technical findings and human-factor indicators.
- **Assessment:** what can and cannot be concluded from the evidence.
- **Response:** safe actions for a helpdesk analyst and escalation criteria.
- **Verification:** how the outcome was checked.
- **Limitations:** missing evidence, untested assumptions, and tool limitations.

## Safety and privacy

- Use synthetic messages, domains, accounts, and indicators unless a real artifact is explicitly authorized for analysis and safely sanitized.
- Do not publish real personal data, credentials, session tokens, internal hostnames, or confidential message content.
- Do not open suspicious links or execute attachments on a normal workstation.
- Do not conduct deception, credential collection, or live social-engineering tests against real people.
- Record only actions that were actually performed. Mark unperformed tests as not tested.

## Relationship to the main lab

- [IT support troubleshooting tickets](../tickets/)
- [Repository overview](../README.md)
