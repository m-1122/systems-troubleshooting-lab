# Identity Security

Defensive cases involving authentication, account recovery, MFA, privileged access, and suspicious sign-ins.

## Suggested topics

1. MFA fatigue: repeated unexpected prompts and the user's report.
2. Suspicious sign-in: reviewing sign-in context and deciding when to escalate.
3. Password reset: identity verification before account recovery.
4. Session response: understanding when an authorized session revocation may be appropriate.

## Principles

- Verify identity before making account changes.
- Never ask for passwords or one-time codes.
- Use least privilege and approved role assignments.
- Treat sign-in risk signals as evidence to assess, not automatic proof of compromise.
- Follow the organization's incident-response and escalation procedures.
- Document what was actually checked and what remains unknown.

Cases should use a test tenant or synthetic data and should not expose real identities, tenant identifiers, or authentication secrets.
