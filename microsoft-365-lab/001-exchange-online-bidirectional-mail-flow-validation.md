# 001 — Exchange Online bidirectional mail-flow validation

**Type:** Standalone Microsoft 365 lab exercise — not an ITSM incident ticket  
**Environment:** Personal Microsoft 365 test tenant and external Gmail mailbox  
**Date:** 27–28 December 2026  
**Target role:** Junior IT Support / Service Desk L1  
**Result:** Bidirectional external email flow verified for the tested accounts

## Objective

Verify that a test mailbox in Exchange Online can send an external email and receive a reply from an external mailbox. The purpose is to establish a concrete L1 support proof point for basic Microsoft 365 mail access and external mail flow.

## Test sequence

1. A message was sent from the Microsoft 365 test mailbox to an external Gmail mailbox.
2. The message appeared in the Gmail conversation.
3. A reply was sent from Gmail to the Microsoft 365 test mailbox.
4. The reply appeared in the Microsoft 365 mailbox in Outlook on the web.

## Observed result

**Pass — tested send-and-reply path completed.**

The supplied screenshots show:

- The original Microsoft 365 test message in the Gmail conversation.
- The reply sent from the external Gmail address.
- The reply displayed in the Microsoft 365 mailbox.
- The reply body: `Reply test successful - Exchange Online.`

This verifies the tested end-to-end path between these two mailboxes at the time of the exercise.

## What this demonstrates for L1

- Basic Outlook on the web mailbox access.
- A controlled external send-and-receive test.
- Recognition that a successful round trip is stronger evidence than merely seeing a message in Sent Items.
- Clear recording of the tested accounts, direction, result, and scope.

## What this does not prove

This test does not independently verify:

- Delivery to every external domain or recipient.
- Mail-flow rules, connectors, accepted domains, or transport configuration.
- Shared mailbox permissions or delegation.
- Message trace investigation or mail-flow troubleshooting under failure conditions.
- Anti-spam, anti-phishing, Defender for Office 365, or quarantine administration.
- Teams, SharePoint, OneDrive, Intune, or Conditional Access administration.

A successful test is evidence for this specific path, not a blanket guarantee that the tenant's entire email configuration is correct.

## Evidence handling

The screenshots were reviewed during the lab session. They contain account names and email addresses, so they are not embedded in this public repository. Before publishing any screenshot, replace or obscure:

- Personal and test email addresses.
- Tenant and directory identifiers.
- Names or other identifiers not required to understand the result.
- Browser profile details and unrelated account information.

Do not publish passwords, recovery codes, authentication tokens, or unredacted audit exports.

## Suggested L1 ticket note

If this test were being recorded in a real support ticket, the factual closure note would be:

> A controlled external mail-flow test was completed using the affected test mailbox. An outbound message reached the external Gmail mailbox, and the reply was received in the Exchange Online mailbox through Outlook on the web. The tested path succeeded. No conclusion is made about other recipients, mail-flow policies, or untested clients.

This is an example of concise operational wording; it is not a real customer incident record.

## L1 follow-up if a user still reports an email problem

1. Identify whether the issue affects sending, receiving, one recipient, one domain, or all mail.
2. Compare Outlook on the web with the desktop client to isolate a client-specific issue.
3. Check account status, license, service health, and mailbox access using authorized support permissions.
4. Capture exact timestamps, sender, recipient, subject, and any NDR/error code; protect personal data.
5. Use message trace or administrator escalation only where the role and tenant permissions authorize it.
6. Communicate the verified scope and avoid claiming a tenant-wide resolution from one successful test.

## Final assessment

**Verified:** bidirectional external email exchange between the two tested mailboxes.

**Not claimed:** enterprise Exchange administration or complete Microsoft 365 service readiness.
