# 001: Simulated helpdesk impersonation — urgent password reset request

**Status:** Completed — tabletop scenario  
**Environment:** Synthetic scenario; no real person was contacted  
**Date:** 2026-12-20  
**Role:** Helpdesk L1  
**Focus:** Pretexting, authority pressure, identity verification, and least privilege

## Scenario

A caller claims to be a senior employee who has lost access to their account before an important meeting. They ask the helpdesk analyst to reset the password immediately and send the temporary password to a personal email address.

The caller says that a manager has approved the exception and asks the analyst not to delay the request with the normal identity-verification process.

This is a fictional tabletop scenario. No call was made and no real employee or account was involved.

## Request received

| Field | Scenario detail |
|---|---|
| Claimed identity | Senior employee |
| Requested action | Immediate password reset |
| Claimed reason | Important meeting starting soon |
| Requested exception | Skip standard verification |
| Delivery request | Send temporary password to a personal email address |
| Evidence available | Caller statements only; no independently verified identity |

## Social-engineering analysis

| Indicator | Observable behavior | Possible influence |
|---|---|---|
| Authority | Caller claims a senior role and manager approval | Analyst may feel pressure to comply |
| Urgency | Important meeting is about to start | Reduces time for careful checks |
| Pretexting | Lost-access story provides a plausible reason | Makes the request appear routine |
| Process bypass | Caller asks to skip verification | Attempts to weaken a security control |
| Untrusted delivery channel | Caller requests a personal email address | Could expose account recovery information |

These are observable tactics in the scenario. They do not prove the caller's real identity or intent.

## Risk assessment

The request combines an account-recovery action with an attempt to bypass identity verification and use an untrusted delivery channel.

A password reset changes control of an account. If the requester is not verified, completing the action could enable account takeover. The claimed seniority and urgency do not reduce that risk.

## Helpdesk decision

**Decision:** Decline the reset until identity is verified; follow the approved escalation route if the request remains urgent or an exception is claimed.

Reasons:

1. The caller's identity has not been independently established.
2. Caller ID, job title, familiarity, or knowledge of internal details are not sufficient proof.
3. A manager's claimed approval must be checked through an approved trusted channel.
4. A temporary password must not be sent to a personal email address.
5. The analyst must not bypass mandatory controls because of time pressure.

## Safe verification workflow

1. Explain that the same identity-verification process applies to every account, regardless of job title or urgency.
2. Use the organization's approved verification procedure.
3. If a callback is required, use a trusted number already stored in the company directory. Do not use a number supplied by the caller.
4. Verify any claimed manager approval through an independent, approved channel.
5. Deliver recovery instructions only through the organization's approved method.
6. Record the request, checks performed, decision, and escalation in the ticket.
7. If identity cannot be verified, do not make the account change.

## Example user communication

> I understand that you need access urgently. To protect your account, I need to complete the standard identity-verification process before making a password change. I can guide you through the approved verification route, or escalate the request to the appropriate team. I cannot send a temporary password to a personal email address.

The response acknowledges the user's problem without accusing them or weakening the security process.

## Evidence and audit trail

For a real helpdesk ticket, record only the minimum necessary information:

- Request time and communication channel.
- Requested account action.
- Verification method required and whether it succeeded.
- Whether an independent callback or approval check was completed.
- Decision and reason.
- Escalation or ticket reference.

Do not record passwords, one-time codes, identity documents, or unnecessary personal data in the ticket.

## Verification

This was a tabletop exercise. No password reset was attempted, no identity was verified, and no account or access was changed.

## Lessons learned

- Urgency and seniority are not substitutes for identity verification.
- A legitimate support process should remain consistent under pressure.
- A trusted callback channel must come from an independently maintained directory.
- A calm, respectful refusal can protect the organization without escalating conflict.
- A good helpdesk record documents both the request and why the action was not performed.

## Limitations

- No real caller or employee was involved.
- No organization's specific identity-verification policy was available; a real analyst must follow their employer's procedure.
- No account change or audit-log verification was performed.
