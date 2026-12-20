# Identity Security

Defensive cases involving authentication, account recovery, MFA, privileged access, and suspicious sign-ins.

## Cases

- [001 — Suspicious sign-in triage](001-suspicious-sign-in-triage.md): proposed read-only workflow and KQL example; query not executed.

## Relevant existing IT Support tickets

- [012 — Entra ID password reset and audit-log verification](../../tickets/012-entra-password-reset-audit-log.md)
- [013 — Helpdesk Administrator role, session revocation, and cleanup](../../tickets/013-entra-helpdesk-role-and-revoke-sessions.md)

## Principles

- Verify identity before making account changes.
- Never ask for passwords or one-time codes.
- Use least privilege and approved role assignments.
- Treat sign-in risk signals as evidence to assess, not automatic proof of compromise.
- Follow the organization's incident-response and escalation procedures.
- Document what was actually checked and what remains unknown.

Cases should use a test tenant or synthetic data and should not expose real identities, tenant identifiers, or authentication secrets.
