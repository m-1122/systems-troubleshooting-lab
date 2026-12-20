# 002: Enterprise phishing triage — helpdesk-to-security handoff

**Status:** Proposed runbook — not executed in a live tenant  
**Environment:** Procedure design based on public Microsoft guidance  
**Role:** Helpdesk L1 intake and evidence preservation; security team performs authorized investigation and containment

## Objective

Provide a repeatable first-line workflow when a user reports a suspicious email. The goal is to preserve useful evidence, determine what the user did, establish initial scope, and hand off a precise record to the security team.

This document does not claim that a real message was investigated or that any mailbox was remediated.

## 1. Intake: establish the timeline and user interaction

Ask calmly and without blame:

1. When did the message arrive? Record local time and time zone.
2. Did you open the message?
3. Did you click a link, scan a QR code, reply, call a number, or open an attachment?
4. Did you enter a password, approve an MFA prompt, provide a code, or download a file?
5. Did you notice a browser warning, unexpected login, or other unusual activity?
6. Have you reported or forwarded the message already?

Record the answers as reported by the user. Do not infer actions that have not been confirmed.

## 2. Preserve the message and evidence

Using the organization's approved reporting route:
- Preserve the original email in its native format when policy permits.
- Record the Message-ID, sender, Reply-To, recipient, subject, and received timestamp.
- Preserve full headers and the receiving system's SPF, DKIM, and DMARC results.
- Record the original URL target as text without opening it.
- Record attachment names and hashes only when authorized tooling is available.
- Record the source of each artifact and any redaction applied.

Do not forward confidential messages to personal accounts or upload them to unapproved public scanners. Do not delete the original before evidence-preservation requirements are met.

## 3. Initial technical review

Check the evidence available to your role:
- Does the display name match the actual sender address?
- Is Reply-To expected and consistent?
- Does the sending domain resemble the claimed organization?
- Do the authentication results align with the message's claimed origin?
- Does the link text differ from the actual destination?
- Are there unexpected attachments, QR codes, or requests to install remote-access tools?
- Does the content use urgency, fear, authority, secrecy, or an unusual payment/access request?

A single indicator is not proof. Authentication failures, unusual domains, and message wording must be evaluated in context. Record both supporting and contradictory evidence.

## 4. Scope impact — do not stop at the one reporter

If authorized tools and permissions are available, the security or messaging team should determine:
- Message-ID and delivery status.
- Other recipients and similar message variants.
- Whether the message was quarantined, blocked, or delivered.
- Whether users clicked, replied, opened an attachment, or submitted credentials.
- Whether related identity or endpoint alerts exist.

Helpdesk L1 should not claim that only one user was affected unless recipient scope has actually been checked.

## 5. Correlate identity and endpoint evidence

Escalate for authorized review when the user clicked, entered credentials, approved an unexpected MFA prompt, or executed/downloaded a file.

Potential follow-up evidence includes:
- Entra ID sign-in events around the reported time.
- MFA method and authentication results.
- Password-reset or session-revocation audit events.
- Endpoint protection alerts and process telemetry.
- Browser or endpoint download/execution evidence.

An unusual IP address or location alone is not proof of compromise. Compare it with the user's confirmation, expected device/application, VPN use, and other available evidence.

## 6. Decision and escalation

| Condition | Helpdesk L1 action |
|---|---|
| Message received, no interaction reported | Preserve and report according to policy; provide safe user guidance |
| Link clicked, no credentials entered | Record exact time and browser/device context; escalate for web/endpoint review |
| Credentials or MFA code entered / unexpected MFA approved | Treat as potentially compromised; urgent escalation to identity/security team |
| Attachment downloaded or executed | Urgent endpoint/security escalation; do not run or inspect it on a normal workstation |
| Multiple users or executive impersonation | Escalate as a potentially broader campaign |
| Evidence is incomplete or conflicting | Mark inconclusive; state what is missing and request security review |

Only perform password reset, session revocation, message purge, mailbox rule changes, or endpoint isolation when the assigned role and approved incident playbook explicitly authorize the action.

## 7. Security handoff template

**Incident/ticket reference:**  
**Reported by / time / time zone:**  
**Message-ID:**  
**Sender / Reply-To / subject:**  
**Recipients and scope checked:**  
**User interaction:** received / opened / clicked / replied / credentials entered / MFA approved / attachment downloaded / executed  
**Authentication results:** SPF / DKIM / DMARC and source of results  
**URL and attachment evidence:**  
**Related identity/endpoint evidence:**  
**Assessment:** benign / suspicious / likely phishing / inconclusive  
**Confidence and rationale:**  
**Actions performed by Helpdesk:**  
**Actions not performed / authorization boundary:**  
**Requested action from Security:**  
**Next owner and update due:**  

## 8. Closure and verification

A case may be closed only when the responsible owner confirms:
- The affected population was assessed.
- Required containment and recovery actions were completed by authorized personnel.
- The user received clear follow-up instructions.
- Evidence and the decision are recorded.
- Any follow-up control or awareness improvement has an owner.

Do not mark an incident contained merely because the email was reported or deleted.

## Verification status

This is a proposed workflow. It has not been executed against Microsoft 365, Exchange Online, Defender, or a production mail system.

## References

- [Microsoft Learn — Phishing investigation playbook](https://learn.microsoft.com/en-us/security/zero-trust/security-operations-playbook-phishing)
- [Microsoft Defender for Office 365 — Security Operations Guide](https://learn.microsoft.com/en-us/microsoft-365/security/office-365-security/mdo-sec-ops-guide)
- [MITRE ATT&CK — Phishing (T1566)](https://attack.mitre.org/techniques/T1566/)
