# 001: Simulated phishing email analysis — urgent Microsoft 365 password notice

**Status:** Completed — tabletop analysis of a synthetic message  
**Environment:** Synthetic example only; no email was sent or received  
**Date:** 2026-12-20  
**Role:** Defensive analysis / Helpdesk L1

## Scenario

A user reports an unexpected email claiming that their Microsoft 365 account will be disabled unless they confirm their password immediately.

The message is a constructed training example. The sender, recipient, message identifiers, domain, and URL below are fictional and use reserved example domains. This case does not represent a real incident.

## User report

> "I received a message saying my mailbox will be suspended today. It asks me to sign in using a button. I was not expecting it."

Initial questions:

- Did you only receive the email, or did you click the button?
- If you clicked it, did you enter a username, password, or MFA code?
- Did you approve an MFA notification that you were not expecting?
- Did you download or open an attachment?
- Approximately when did this happen? Record the time and time zone.

Do not assume the user clicked the link or entered credentials until they confirm it.

## Synthetic message evidence

| Field | Synthetic value | Observation |
|---|---|---|
| From | Microsoft 365 Support <notice@example.com> | Display name claims a trusted service; sender domain is not an official Microsoft domain |
| Reply-To | helpdesk@example.net | Different from the From domain |
| To | user@example.org | Reserved example address |
| Subject | Action required: mailbox suspension today | Uses urgency and threat of service interruption |
| Link text | Review account | Generic call to action |
| Link target | https://account-review.example.com/sign-in | Synthetic reserved example domain; not opened |
| Attachment | None in this scenario | No attachment analysis required |

The visible sender name is not proof of identity. The actual sender address and reply address must be assessed separately.

## Synthetic header findings

The following values are part of the exercise, not captured headers from a real mailbox.

| Authentication check | Synthetic result | Interpretation |
|---|---|---|
| SPF | fail | The sending host is not authorized by the example domain's SPF policy in this scenario |
| DKIM | none | No DKIM signature is available in this synthetic example |
| DMARC | fail | The message does not pass the example domain's DMARC policy |

These results strengthen the suspicion, but authentication results must be interpreted in the context of the receiving system and the complete headers. A single SPF, DKIM, or DMARC result is not, by itself, a universal verdict on message legitimacy.

## Technical analysis

1. **Sender identity:** The display name impersonates a recognizable business service, while the actual sender uses example.com.
2. **Reply path:** The Reply-To value differs from the From domain. This is an indicator worth investigating, not proof by itself.
3. **Destination:** The synthetic link uses example.com rather than an independently verified official service domain. The link was not opened.
4. **Authentication:** The exercise's SPF and DMARC failures and absent DKIM signature are consistent with a suspicious message.
5. **Attachments:** None were included in this scenario.

No DNS lookup, link visit, attachment execution, or external reputation check was performed. No claim is made about the infrastructure or reputation of any real domain.

## Social-engineering analysis

| Indicator | Evidence in the synthetic message | Possible effect |
|---|---|---|
| Authority / impersonation | Display name claims to be Microsoft 365 Support | Encourages trust in the sender |
| Urgency | "today" and "Action required" | Reduces time available for careful review |
| Fear of loss | Threat of mailbox suspension | Pressures the user to act to avoid disruption |
| Generic call to action | "Review account" | Hides the actual destination behind a button |

The analysis describes observable persuasion techniques. It does not make assumptions about the sender's identity or intent beyond the indicators in the exercise.

## Assessment

**Disposition:** Likely phishing — synthetic tabletop scenario  
**Confidence:** High for the constructed example, because multiple independent indicators were deliberately included.

The scenario contains a mismatch between the claimed sender identity and the sender domain, a different Reply-To domain, an unverified login destination, urgency, a threat of service interruption, and failing synthetic authentication results.

For a real message, the final assessment would require the original message and complete headers, plus the organization's approved email-security telemetry. This synthetic case cannot establish anything about a real campaign.

## Helpdesk L1 response

1. Ask the user not to click the link, reply, or open any attachment.
2. Establish whether the user clicked the link, entered credentials, approved an MFA prompt, or downloaded anything.
3. Preserve the original message and full headers using the organization's approved reporting process.
4. Do not forward the message to a personal mailbox or upload confidential content to a public scanner.
5. Report or escalate it through the organization's security process.
6. If credentials may have been submitted, immediately follow the organization's account-compromise playbook and notify the responsible security team. Perform password reset or session revocation only through approved procedures and assigned permissions.
7. Give the user a calm, non-blaming explanation and tell them how to report similar messages.

## Verification

This was a tabletop exercise. No email was delivered, no mailbox was inspected, no account was changed, and no containment action was performed.

A real incident would require confirmation from the mail-security system and, where relevant, identity sign-in and audit logs.

## Lessons learned

- A trusted display name does not authenticate the sender.
- SPF, DKIM, and DMARC are useful evidence, but must be interpreted with the full message context.
- Urgency and fear can push a user to bypass their normal verification habits.
- Asking whether the user clicked or submitted credentials changes the incident's priority and response path.
- Helpdesk should preserve evidence, communicate without blame, and escalate through approved procedures.

## Limitations

- All message data and authentication results are synthetic.
- No live domain, link, email, attachment, or account was tested.
- No mail gateway, DNS, SIEM, or identity logs were available.
- No real malicious activity or user impact is claimed.

## References

- [RFC 7208 — Sender Policy Framework (SPF)](https://www.rfc-editor.org/rfc/rfc7208)
- [RFC 6376 — DomainKeys Identified Mail (DKIM)](https://www.rfc-editor.org/rfc/rfc6376)
- [RFC 7489 — Domain-based Message Authentication, Reporting, and Conformance (DMARC)](https://www.rfc-editor.org/rfc/rfc7489)
