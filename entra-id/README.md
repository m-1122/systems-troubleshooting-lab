# Microsoft Entra ID Support Lab

A practical, evidence-led lab for **Junior IT Support / IT Support L1 / Service Desk L1** roles.

This area focuses on identity, authentication and access control in Microsoft Entra ID. It complements, but is separate from the [Microsoft 365 Support Lab](../microsoft-365-lab/README.md), which documents user-facing workloads such as Outlook and Exchange Online.

## Scope

- User account state and identity lifecycle.
- Security groups, membership types and group-based access concepts.
- Authentication methods, MFA and sign-in troubleshooting.
- Directory roles, role assignment and least privilege.
- Sign-in logs and audit logs.
- Safe escalation and evidence handling.

## Entra ID and Microsoft 365 — the boundary

| Area | Primary focus | Examples |
|---|---|---|
| Microsoft Entra ID | Identity and access control | Users, groups, authentication methods, MFA, directory roles, sign-in and audit logs |
| Microsoft 365 workloads | User productivity services | Exchange Online, Outlook, Teams, SharePoint, OneDrive, service health and licensing |

The services integrate with one another. For example, an Outlook on the web sign-in can be investigated in Entra ID sign-in logs, while the target resource can be Exchange Online. Identity authentication does not by itself prove that every workload permission is correctly configured.

## Practical validation reports

- [001 — Identity, authentication and access validation](001-identity-authentication-and-access-validation.md)
  - Test-user state, Business Premium license and service-plan inspection.
  - Authenticator registration and interpretation of successful, failed and interrupted sign-in events.
  - Application versus resource, Conditional Access event scope, and security-group metadata.
  - Explicit boundaries around untested effective permissions and tenant-wide policy enforcement.

## Existing practical cases

- [Ticket 012 — Entra ID password reset and audit-log verification](../tickets/012-entra-password-reset-audit-log.md)
  - Test-user password reset and related audit events.
  - Explicit limitations: no post-reset sign-in test and no session-revocation verification.
- [Ticket 013 — Helpdesk role assignment and session revocation](../tickets/013-entra-helpdesk-role-and-revoke-sessions.md)
  - Least-privilege role assignment, audit evidence and cleanup in a test tenant.
  - Explicit limitations: functional password-reset permission and post-revocation sign-in were not independently tested.

## Current lab observations

The following observations were made in the personal Microsoft 365 / Entra test tenant during a January 2027 lab session. They are bounded to the displayed test account and events; they are not claims about a production tenant.

| Check | Observed result | Evidence boundary |
|---|---|---|
| Test-user account | Account visible and enabled | Does not establish broader identity lifecycle administration |
| Assigned product | Microsoft 365 Business Premium shown as Active | User-level license view showed 53/53 service plans enabled; this does not prove each workload is configured or usable |
| Authentication method | Microsoft Authenticator registered; device label visible in portal | Registration does not alone prove tenant-wide MFA enforcement |
| Sign-in event | Successful interactive sign-in to One Outlook Web | One event only |
| Target resource | Office 365 Exchange Online | Identifies the resource in that sign-in event |
| Authentication result | MFA requirement shown; event details reported MFA completed in Azure AD | Confirms MFA completion for this event, not every sign-in |
| Security group | SG-Helpdesk-Lab; Security type; Cloud source; Assigned membership | Two user members observed |
| Group role assignments | No roles found for this group in the displayed role view | Does not mean the group has no other access assignments elsewhere |

**Important distinctions**

- A registered authentication method is not the same as an MFA requirement being enforced for every sign-in.
- An Application and a Resource are different sign-in fields. In the observed event, the application was One Outlook Web and the resource was Office 365 Exchange Online.
- Assigned group membership means members are managed by explicit additions/removals; it does not mean the group has an Entra directory role.
- Membership in a security group does not automatically grant access to a workload. The group must be assigned to or used by the relevant resource or access-control mechanism.
- A group with no role assignment can still be useful for other access-control purposes.
- Role-assignable groups require specific configuration. Do not convert an ordinary security group or grant privileged roles without a defined requirement and authorization.

## L1 troubleshooting workflow

For a user who cannot sign in or access a Microsoft 365 workload:

1. Identify the affected user, workload, device, start time, error and business impact.
2. Check whether the account exists and is enabled, using authorized permissions.
3. Confirm whether the expected license is assigned and relevant service plans are enabled.
4. Separate authentication failure from authorization or workload-permission failure.
5. Review the relevant sign-in event: application, resource, status, authentication requirement, authentication details and Conditional Access result when available.
6. Review audit logs when investigating an administrative change.
7. Preserve timestamps and error text; do not collect passwords, MFA codes, recovery codes, tokens or unnecessary identifiers.
8. Escalate privileged-role, tenant-wide policy, suspicious sign-in and security-control issues to the authorized administrator.

This is an L1-oriented workflow. It is not a claim that every branch has been exercised in this lab.

## Evidence and privacy rules

Use these labels consistently:

- **Verified in session:** directly observed result with evidence.
- **Confirmed in lab:** action/result confirmed during the exercise, with evidence boundaries stated.
- **Not tested:** no practical evidence; do not claim the skill.
- **Learning target:** useful next skill, not demonstrated competence.

Do not publish private UPNs, tenant IDs, object IDs, IP addresses, passwords, MFA codes, recovery codes, access tokens or unsanitized screenshots.

## Next useful exercises

Prioritize distinct L1 proof points rather than adding many shallow examples:

1. Group membership versus actual resource access — identify where a group is assigned and verify the resulting access using a test resource.
2. Account lifecycle — controlled enable/disable or onboarding/offboarding workflow with audit verification.
3. Sign-in failure investigation — interpret a controlled failed sign-in and distinguish account, credential, MFA and policy causes.
4. Role-based administration — compare a standard user, Helpdesk Administrator and role-assignable group concepts without unnecessary privilege elevation.

Only mark an exercise as completed after the action and verification have actually been performed.

## Related portfolio areas

- [Microsoft 365 Support Lab](../microsoft-365-lab/README.md) — Exchange Online and user-facing Microsoft 365 support.
- [IT Support tickets](../tickets/) — cross-platform troubleshooting cases.
- [Main portfolio README](../README.md) — role positioning and selected evidence.
