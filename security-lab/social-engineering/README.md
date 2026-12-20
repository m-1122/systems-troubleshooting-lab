# Social Engineering Analysis

This section studies how attackers exploit trust, authority, urgency, fear, familiarity, repetition, and routine support processes. The focus is defensive: recognize observable tactics, verify identity, and follow approved procedures.

## Cases

- [001 — Helpdesk impersonation](001-simulated-helpdesk-impersonation.md): a fictional password-reset request that attempts to bypass verification.
- [002 — MFA fatigue](002-mfa-fatigue-tabletop.md): repeated unexpected prompts combined with a caller's pressure to approve one.

## Helpdesk-focused patterns

- **Impersonation:** a caller claims to be an employee, manager, or external provider.
- **Pretexting:** the caller invents a plausible story to obtain access or a change.
- **Authority pressure:** the caller claims that a senior person has approved an exception.
- **Urgency:** the caller demands an immediate password reset or MFA change.
- **Process bypass:** the caller asks the analyst to skip identity verification.
- **MFA manipulation:** the user is pressured to approve an unexpected prompt or disclose a code.

## Defensive verification principles

1. Use only the organization's approved identity-verification process.
2. Do not rely on caller ID, display names, familiarity, job title, or knowledge of internal details as proof of identity.
3. Call back using a trusted number already stored in the organization's directory, not a number supplied during the request.
4. Never ask a user to disclose a password or one-time authentication code.
5. Do not bypass approval, dual-control, or escalation requirements because of urgency.
6. Record the request, checks performed, outcome, and escalation.

## Human-factors principle

Analyze the interaction and the process, not a person's personality. A trustworthy support process makes reporting easy, does not punish users for asking for help, and gives analysts a clear checklist when a caller applies pressure.
