# 002 — Microsoft 365 tenant, account and MFA validation

**Exercise type:** Standalone Microsoft 365 lab — not a customer incident  
**Environment:** Personal Microsoft 365 test tenant  
**Date:** 27–28 December 2026  
**Target roles:** Junior IT Support / IT Support L1 / Service Desk L1  
**Overall result:** Core test-account setup, license assignment, password reset/change, MFA setup checks and user mailbox access were completed in the lab. The evidence does not establish tenant-wide security enforcement or production administration experience.

## Executive summary

This exercise records the identity and account-readiness work completed before the Exchange Online mail-flow test documented separately in [001 — Exchange Online bidirectional mail-flow validation](001-exchange-online-bidirectional-mail-flow-validation.md).

The lab included a Microsoft 365 Business Premium trial, an administrative account used for lab administration, and a separate test user. The test user received the Business Premium trial license. Microsoft Authenticator was configured and used for MFA verification for both accounts. The test user's password was reset, changed by the user, and stored securely outside the repository. The test user then accessed Outlook on the web.

**Recruiter-relevant proof points**
- Completed a basic Microsoft 365 test-user and license-readiness workflow.
- Performed a test-user password reset and supported the subsequent password change.
- Configured and tested Microsoft Authenticator-based MFA for the two lab accounts.
- Distinguished successful MFA approval from proof of an enforced tenant-wide MFA policy.
- Kept administrative and user identities separate and avoided publishing credentials or tenant identifiers.

## Environment and scope

| Item | Lab state | Evidence boundary |
|---|---|---|
| Microsoft 365 tenant | Personal test tenant created and accessible | Not a production tenant |
| Subscription | Microsoft 365 Business Premium Trial active during the exercise | Trial status is not a permanent entitlement |
| Administrative identity | Separate account named **IT Lab Admin** | Used for lab administration; no credentials or identifiers published |
| Test identity | Separate user with display name **M365 Lab User** | Test account, not a real customer identity |
| License | Business Premium assigned to M365 Lab User | Confirms this assignment only |
| Authentication method | Microsoft Authenticator configured for both accounts | Does not prove every sign-in is challenged |
| User workload access | Outlook on the web opened as M365 Lab User | User-side mailbox access only |

The administrative account had the License Administrator role. Other role details are intentionally not reproduced here because they are not necessary to establish the L1 proof point. No Global Administrator assignment is claimed.

## Procedure and observed outcomes

### 1. Tenant and account readiness

**Actions completed**
- Created and accessed a personal Microsoft 365 test tenant.
- Confirmed that the Microsoft 365 Business Premium trial was active.
- Used a separate administrative identity for lab administration.
- Created or prepared the separate M365 Lab User test identity.
- Assigned the Business Premium trial license to M365 Lab User.

**Outcome:** Tenant access, test identities and the test user's license assignment were confirmed during the lab session.

**L1 relevance:** A first-line technician should be able to establish which identity is affected, distinguish an administrative identity from a standard user, and check whether an expected license is assigned before escalating an application-access problem.

**Not established:** License provisioning at enterprise scale, automated group-based licensing, license reclamation, billing administration, or troubleshooting of a failed license assignment.

### 2. Administrative-account MFA check

**Actions completed**
- Signed in as IT Lab Admin using its password.
- Selected Microsoft Authenticator as the verification method.
- Approved the sign-in request in the Authenticator app on the phone.
- Reached the subsequent account-security setup prompt and selected **Not now**.

**Outcome:** The Authenticator approval step succeeded for this sign-in.

**Evidence boundary:** This confirms a successful MFA approval in the observed sign-in flow. It does not show that MFA is required at every sign-in, that a Conditional Access policy is configured, or that security defaults or another tenant-wide enforcement mechanism is enabled.

### 3. Test-user password reset and password change

**Actions completed**
- Reset the M365 Lab User password and obtained a temporary password through the administrative workflow.
- Signed in as the test user and changed the temporary password.
- Stored the new password in KeePass, outside the public repository.

**Outcome:** The test user completed the password-change step.

**L1 relevance:** The exercise demonstrates the basic support sequence of handling a password reset, directing the user through the change process, and keeping credentials out of ticket notes and public documentation.

**Not established:** A full password-reset audit investigation, self-service password reset configuration, hybrid password writeback, session revocation, or a formal identity-verification procedure for a real organization.

### 4. Test-user MFA setup and verification

**Actions completed**
- Signed in as M365 Lab User.
- Configured Microsoft Authenticator as an authentication method.
- Completed the test verification flow and confirmed that the method worked.

**Outcome:** Authenticator setup and a test verification for M365 Lab User were confirmed during the lab session.

**Evidence boundary:** This is evidence of method registration and a successful test flow for this account. It is not evidence of tenant-wide MFA enforcement, Conditional Access policy design, risk-based authentication, authentication-strength configuration, or recovery-method governance.

### 5. Outlook on the web access

**Actions completed**
- Signed in to Outlook on the web as M365 Lab User.
- Confirmed that the mailbox opened and was accessible.

**Outcome:** User-side Outlook on the web access was confirmed.

The subsequent external send-and-reply validation is documented as a separate exercise in [001 — Exchange Online bidirectional mail-flow validation](001-exchange-online-bidirectional-mail-flow-validation.md). Keeping the account-readiness work separate from the mail-flow case makes each proof point easier to review.

## Evidence matrix

| Competency or check | Status | What the evidence supports |
|---|---|---|
| Personal tenant access | **CONFIRMED IN LAB** | Tenant was accessed during the exercise |
| Trial subscription active | **CONFIRMED IN LAB** | Business Premium trial was active at the time |
| Test-user license assignment | **CONFIRMED IN LAB** | License assigned to M365 Lab User |
| Separate admin and test identities | **CONFIRMED IN LAB** | Distinct identities used in the workflow |
| Admin Authenticator approval | **VERIFIED IN SESSION** | One observed sign-in approval succeeded |
| Test-user password reset/change | **CONFIRMED IN LAB** | Temporary password was changed by the user |
| Test-user Authenticator setup | **CONFIRMED IN LAB** | Method registration and test verification completed |
| Outlook on the web access | **CONFIRMED IN LAB** | Test user's mailbox opened |
| Tenant-wide MFA enforcement | **NOT TESTED** | No claim about enforcement at every sign-in |
| Conditional Access | **NOT TESTED** | No policy creation or evaluation demonstrated |
| Hybrid AD DS / Entra ID | **NOT TESTED** | No domain controller, sync, or password-writeback exercise |
| Intune / Defender administration | **NOT TESTED** | No enrollment, compliance, endpoint, or alert workflow demonstrated |

**Status terminology**
- **Verified in session:** a specific outcome was directly observed during the exercise.
- **Confirmed in lab:** the action and result were confirmed by the user during the exercise, but no sanitized screenshot or export is published in this repository.
- **Not tested:** no practical evidence is available; do not present it as a skill demonstrated by this case.

## L1 support workflow: account, license or MFA complaint

For a user who cannot sign in or open a Microsoft 365 workload:

1. **Scope the impact:** identify the affected user, application, device, start time, error text and business impact. Establish whether one user or multiple users are affected.
2. **Separate authentication from authorization:** determine whether the user cannot complete sign-in, can sign in but cannot open a workload, or can open the workload but lacks access to specific data.
3. **Check account readiness:** using authorized permissions, review account state and whether the expected license is assigned.
4. **Check the authentication method:** establish whether the user can access the registered method. Do not ask the user to disclose an approval code, password, recovery code or token.
5. **Compare access paths:** where appropriate, compare the affected desktop/mobile client with the web experience to help isolate a client-specific symptom.
6. **Check service health:** look for a relevant Microsoft 365 service advisory before treating a multi-user symptom as an isolated endpoint issue.
7. **Preserve evidence:** record timestamps, exact error text, affected workload and checks performed. Exclude secrets and unnecessary personal data.
8. **Escalate safely:** policy, privileged-role, tenant-wide, suspicious sign-in and security-control issues should go to the authorized identity or Microsoft 365 administrator with concise evidence.

This is an L1-oriented diagnostic sequence. It is not a claim that every branch was executed in this lab.

## Security, privacy and least-privilege handling

- Keep standard test-user activity separate from administrative activity.
- Use only the permissions needed for the task; do not elevate an account simply to make a lab step easier.
- Never put passwords, temporary passwords, MFA codes, recovery codes, access tokens, tenant IDs, object IDs or private UPNs in a public ticket or repository.
- Do not approve an unexpected MFA prompt. Confirm the sign-in context with the user and escalate suspected MFA fatigue or account compromise.
- Sanitize screenshots and exports before publication. The screenshots and account details from this exercise are not committed to this repository.

## Limitations and next evidence

This case is deliberately bounded. It does not demonstrate:
- Conditional Access configuration or policy troubleshooting.
- Enforced MFA for all users or all sign-ins.
- Active Directory Domain Services, domain join, Entra Connect, hybrid identity or password writeback.
- Self-service password reset configuration or its audit trail.
- Session revocation or sign-in-log investigation.
- Intune enrollment/compliance, Defender alert triage, or endpoint remediation.
- Exchange administration beyond the separate mail-flow test.

A useful next identity exercise would be a controlled sign-in-log investigation or a documented password-reset audit-log case, provided it adds a distinct and sanitized proof point rather than repeating this setup work.

## Example L1 ticket note

> Confirmed the affected test identity and reviewed account readiness using the available lab administration permissions. The expected Microsoft 365 license was assigned. The user completed the password-change flow and registered Microsoft Authenticator; a test verification succeeded. Outlook on the web opened successfully. This confirms the tested account path only; tenant-wide MFA enforcement, Conditional Access and hybrid identity were not assessed.

This is an illustrative note based on the lab exercise, not a real customer ticket.

## Final assessment

**Demonstrated in this personal lab:** basic Microsoft 365 tenant and test-account readiness, license assignment, password reset/change support, Authenticator registration and verification, and Outlook on the web access.

**Not demonstrated:** production identity administration, tenant-wide MFA enforcement, Conditional Access, hybrid AD–Entra operations, Intune, Defender, or advanced Exchange administration.

The value of this exercise is the documented L1 workflow and its evidence boundaries—not a claim of enterprise administrator proficiency.
