# 002: MFA fatigue — repeated prompts and social pressure

**Status:** Completed tabletop scenario — synthetic  
**Environment:** Fictional exercise; no account or person was contacted  
**Role:** Helpdesk L1 intake and escalation  
**Focus:** Repeated authentication prompts, user pressure, and safe identity response

## Scenario

An employee contacts the helpdesk after receiving several MFA approval prompts they did not initiate. Shortly afterward, a caller claiming to be from IT says the prompts are part of a migration and urges the employee to approve one so that the notifications stop.

The employee has not approved any prompt in the scenario and reports the event.

## Facts versus assumptions

**Known within the scenario**
- The user reports multiple unexpected MFA prompts.
- A caller urged the user to approve a prompt.
- The user says they did not initiate the sign-in.
- No approval or code disclosure has been reported.

**Not known**
- Whether the prompts came from a real authentication attempt.
- Whether the caller is connected to the prompts.
- Whether credentials are already known to another party.
- Whether other employees received similar prompts.

The scenario does not establish an account compromise.

## Social-engineering analysis

| Observable tactic | Scenario evidence | Potential effect |
|---|---|---|
| Repetition / interruption | Multiple prompts | User may approve one simply to stop the interruption |
| Authority claim | Caller says they are from IT | May reduce the user's willingness to challenge the request |
| False explanation | Caller describes a migration | Makes an unexpected prompt seem routine |
| Urgency / relief | Caller says approval will stop prompts | Encourages a quick action rather than verification |

Do not describe the employee as careless. The process should make the safe action obvious and easy.

## Human-factors controls

- Tell users that they should never approve an authentication request they did not initiate.
- Provide a simple, known route to report repeated prompts.
- Use an independently sourced helpdesk contact route; do not use a number supplied by the caller.
- Avoid blaming the user for reporting a suspicious call or prompt.
- Give short next-step instructions and explain when they will receive an update.
- Use a checklist so the analyst does not omit the time, account, device, application, and user-interaction details.

## Helpdesk L1 response

1. Thank the user for reporting the activity.
2. Tell the user not to approve further unexpected prompts and not to share passwords or authentication codes.
3. Ask when the prompts started, how many appeared, and whether any were approved.
4. Ask whether the user clicked a link, entered credentials, or spoke to the caller.
5. Record the details and escalate to the identity/security team using the approved process.
6. Preserve available evidence, including times, application names, and sanitized screenshots where policy permits.
7. Do not reset authentication methods, revoke sessions, or disable the account unless the role and incident playbook authorize that action.

## Example response to the user

> Thank you for reporting this. Do not approve any sign-in request that you did not start, and do not share a password or verification code with anyone. I will record the times and details and route this to our identity/security team for review. We will contact you through the normal company support channel if we need more information.

## Escalation handoff

**Ticket reference:**  
**User-reported start time / time zone:**  
**Number and frequency of prompts:**  
**Application / device shown:**  
**Were any prompts approved or codes disclosed?**  
**Did the user click a link or enter credentials?**  
**Caller details and contact channel:**  
**Sign-in evidence available:**  
**Related phishing or endpoint evidence:**  
**Actions performed:**  
**Requested security action:**  

## Verification

This is a tabletop exercise. No prompts were generated, no caller was contacted, and no account changes were made.

## Limitations

- No actual Entra ID sign-in logs were reviewed.
- No specific organization's MFA policy was available.
- No account compromise or attacker attribution is claimed.

## References

- [Microsoft Defender XDR — Compromised identity incident response SOP template](https://learn.microsoft.com/en-us/defender-xdr/sop-documentation-template)
- [NIST SP 1332 — Human-centered cybersecurity](https://doi.org/10.6028/NIST.SP.1332)
