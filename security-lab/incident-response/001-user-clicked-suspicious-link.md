# 001: User clicked a suspicious link — first-line incident response

**Status:** Proposed runbook — not executed  
**Environment:** Generic enterprise scenario; no real user or endpoint involved  
**Role:** Helpdesk L1 intake, evidence preservation, and escalation

## Scenario

A user reports that they clicked a link in an unexpected email. They are unsure whether they entered credentials. The analyst must establish what happened, avoid destroying evidence, and escalate the event to the correct owner.

## 1. Establish the sequence

Ask in chronological order:
1. When did the message arrive?
2. When did you click the link?
3. What page or application appeared?
4. Did you enter a username, password, payment information, or one-time code?
5. Did you approve an MFA prompt?
6. Did you download or open a file?
7. Did the browser or endpoint display a warning?
8. Have you reused the same password elsewhere? Do not ask the user to tell you the password.

Record the user's answers and time zone. Mark anything they are unsure about as unknown.

## 2. Immediate user guidance

- Do not revisit the link or continue interacting with the page.
- Do not enter additional information or approve unexpected authentication requests.
- Do not delete the original email or browser evidence unless the organization's procedure tells you to.
- Report any new pop-ups, downloads, or account notifications through the approved channel.
- Continue using a different trusted device only if the organization's security team instructs the user to do so.

Avoid telling the user to power off, wipe, or independently scan a potentially affected device unless an authorized incident procedure directs that action.

## 3. Initial triage

| User interaction | Risk signal | L1 handling |
|---|---|---|
| Clicked only; no data entered or file downloaded | Possible exposure; extent unknown | Record URL as text, time, browser/device, and escalate for web/endpoint review |
| Entered credentials | Potential credential compromise | Urgent identity/security escalation; follow approved account recovery process |
| Shared or approved MFA | Potential authentication compromise | Urgent identity/security escalation |
| Downloaded or executed a file | Potential endpoint compromise | Urgent endpoint/security escalation; do not open the file |
| Payment or sensitive data entered | Potential business or data exposure | Escalate to the designated security, privacy, or finance owner |

The risk category is a triage aid, not a final incident classification.

## 4. Evidence to preserve

- Original email and full headers through the approved reporting route.
- Message-ID, sender, Reply-To, subject, and receipt time.
- URL as text; do not open it to verify.
- User's reported action and timeline.
- Device name/asset reference through approved ticket fields.
- Relevant identity or endpoint alert IDs if available.

Do not store secrets, passwords, MFA codes, session tokens, browser cookies, or confidential message content in the public repository.

## 5. Escalation and authority boundaries

Helpdesk L1 should hand off when credentials may have been exposed, MFA was approved unexpectedly, a file was executed, multiple users may be affected, or the evidence is unclear.

Only perform actions such as password reset, token/session revocation, endpoint isolation, mailbox purge, or evidence collection beyond assigned permissions when explicitly authorized by policy and the incident owner.

## 6. Closure criteria

Do not close the ticket merely because the user stopped interacting with the page. The incident owner should confirm:
- Whether identity or endpoint compromise was found.
- Which containment/recovery steps were completed and by whom.
- Whether the user received safe follow-up guidance.
- Whether evidence was preserved and the incident scope was assessed.
- Whether the ticket links to the security incident and records remaining limitations.

## 7. User communication

Use non-blaming language. Thank the user for reporting quickly, state the immediate safe behavior, explain that the security team is reviewing the event, and give the approved follow-up channel.

## Verification

This is a proposed process design. No endpoint, browser, email tenant, or account was inspected and no remediation was performed.

## References

- [Microsoft Learn — Phishing investigation playbook](https://learn.microsoft.com/en-us/security/zero-trust/security-operations-playbook-phishing)
- [CISA — Teach Employees to Avoid Phishing](https://www.cisa.gov/audiences/small-and-medium-businesses/secure-your-business/teach-employees-avoid-phishing)
