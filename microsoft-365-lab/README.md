# Microsoft 365 Support Lab

A focused, evidence-led Microsoft 365 lab for Junior IT Support / Service Desk L1 roles.

This is a standalone lab area, not an ITSM incident ticket. It documents practical Microsoft 365 user-support work without implying production administration experience.

## What this lab demonstrates

- Microsoft 365 tenant and test-user setup in a personal lab ([002 — tenant, account and MFA validation](002-tenant-account-and-mfa-validation.md)).
- License assignment and account readiness checks, including a documented test-user password reset/change.
- Microsoft Authenticator registration and test verification for the lab accounts (not tenant-wide MFA enforcement).
- Outlook on the web access to the Exchange Online mailbox.
- Bidirectional external email-flow validation: a message sent from the Microsoft 365 mailbox reached an external Gmail mailbox, and a reply returned to the Microsoft 365 mailbox.

The lab exercises are documented separately:
- [001 — Exchange Online bidirectional mail-flow validation](001-exchange-online-bidirectional-mail-flow-validation.md)
- [002 — Tenant, account and MFA validation](002-tenant-account-and-mfa-validation.md)

## Evidence status

| Area | Status | Evidence boundary |
|---|---|---|
| Test tenant and user setup | Confirmed in the lab session | Personal test environment; not production experience |
| License and account readiness | Confirmed in the lab session | Does not demonstrate license lifecycle at enterprise scale |
| MFA checks | Confirmed in the lab session | Does not demonstrate Conditional Access policy design |
| Outlook on the web | Confirmed in the lab session | User-side mailbox access |
| External send and receive | Verified | Screenshots show a successful message and reply across Microsoft 365 and Gmail |
| Exchange administration | Not demonstrated | No claim of transport-rule, connector, mailbox-permission, or anti-spam administration |

## L1 support workflow

When a user reports that email is not working:

1. Clarify the symptom, affected user, scope, start time, and business impact.
2. Check whether the issue is isolated to one client, one mailbox, one account, or multiple users.
3. Confirm account status, license assignment, and ability to access Outlook on the web.
4. Check service health and relevant Microsoft 365 advisories when available.
5. Separate client-side symptoms from mailbox, identity, permission, and service-side symptoms.
6. Perform only authorized, reversible checks; preserve relevant error text and timestamps.
7. Verify the result with a controlled send/receive test and document what was and was not tested.
8. Escalate tenant-wide, security-sensitive, or administrator-only issues with concise evidence.

This workflow is a support-oriented checklist, not a claim that every branch was exercised in this lab.

## Scope and limitations

- The lab uses test accounts and is not evidence of production employment.
- A successful external send-and-reply test verifies the tested mail-flow path at that time. It does not prove every sender, recipient, domain, client, or mail-flow policy works.
- No hands-on claim is made for Exchange transport rules, connectors, shared-mailbox delegation, mail-flow tracing, Defender for Office 365, Intune, SharePoint administration, or Teams administration unless a separate case documents and verifies that work.
- Screenshots containing personal addresses, tenant identifiers, or account details are not committed. Evidence must be sanitized before publication.

## How to read this lab

Use the status labels precisely:

- **Verified:** directly observed result with evidence.
- **Confirmed in lab session:** action/result confirmed during the exercise, but no independently publishable screenshot or log is included here.
- **Not demonstrated:** outside the scope of the completed exercise.
- **Learning target:** useful next skill, not a claimed competency.

## Next useful exercises

Only add a new exercise when it produces a distinct L1-relevant proof point:

1. Outlook client versus Outlook on the web troubleshooting.
2. License or account-state diagnosis using a deliberately controlled test condition.
3. Exchange message trace and service-health interpretation, if the lab tenant provides access.
4. Shared mailbox access and permission troubleshooting, with a test account.
5. Teams sign-in or meeting-device troubleshooting.

Do not add all of these just to increase repository size. Prioritize job-relevant cases with reproducible evidence and clear limitations.
