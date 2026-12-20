# Security Analysis & Human Factors Lab

A defensive security portfolio focused on phishing analysis, social engineering awareness, identity security, human factors, and helpdesk incident response.

This lab complements the Windows/Linux troubleshooting tickets and remains separate from the tickets directory. Tickets document technical support incidents; this lab documents security analysis, human-factor scenarios, and proposed operational runbooks.

## Target capability

A security-aware Helpdesk / Service Desk analyst who can:
- Collect a clear user report without blame.
- Preserve evidence and state what is known versus unknown.
- Identify phishing and social-engineering indicators.
- Apply safe identity-verification principles.
- Triage first-line evidence within assigned permissions.
- Produce concise handoffs and escalate to the right team.
- Verify outcomes without claiming actions that were not performed.

## Areas and cases

| Area | Case | Evidence status |
|---|---|---|
| Phishing | [001 — Synthetic phishing email analysis](phishing-analysis/001-simulated-phishing-email-analysis.md) | Synthetic tabletop |
| Phishing | [002 — Enterprise phishing triage runbook](phishing-analysis/002-enterprise-phishing-triage-runbook.md) | Proposed; not executed |
| Social engineering | [001 — Helpdesk impersonation](social-engineering/001-simulated-helpdesk-impersonation.md) | Synthetic tabletop |
| Social engineering | [002 — MFA fatigue](social-engineering/002-mfa-fatigue-tabletop.md) | Synthetic tabletop |
| Identity security | [001 — Suspicious sign-in triage](identity-security/001-suspicious-sign-in-triage.md) | Proposed; KQL not executed |
| Incident response | [001 — User clicked a suspicious link](incident-response/001-user-clicked-suspicious-link.md) | Proposed runbook |
| Human factors | [Human Factors and Cognitive Ergonomics](human-factors/README.md) | Research-informed design principles |

## Method and evidence standard

Use [METHODOLOGY.md](METHODOLOGY.md) for the required structure, evidence labels, technical quality gates, privacy controls, and review scorecard.

Every case must distinguish observed evidence from reproduced tests, synthetic scenarios, proposals, and untested outcomes.

## Human-factors approach

Psychology is applied as an engineering input: reduce avoidable cognitive load, make safe choices clear, use independent identity verification, support non-punitive reporting, and define escalation thresholds. This is not a clinical or neuropsychological assessment of employees.

## Safety and privacy

- Use synthetic messages, domains, accounts, and indicators unless a real artifact is explicitly authorized and safely sanitized.
- Do not publish personal data, credentials, session tokens, internal hostnames, or confidential message content.
- Do not open suspicious links or execute attachments on a normal workstation.
- Do not conduct deception, credential collection, or live social-engineering tests against real people.
- Use read-only investigation until an authorized playbook permits containment.
- Record only actions that were actually performed.

## Relationship to the main portfolio

- [IT Support & Troubleshooting tickets](../tickets/)
- [2027 Employer Alignment Review](../research/2027-employer-alignment-review.md)
- [Repository overview](../README.md)
