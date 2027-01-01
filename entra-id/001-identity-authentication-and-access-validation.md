# 001 — Microsoft Entra ID identity, authentication and access validation

**Exercise type:** Hands-on identity and access troubleshooting lab — not a customer incident  
**Environment:** Personal Microsoft 365 / Entra ID test tenant  
**Date:** 1 January 2027  
**Target roles:** Junior IT Support / IT Support L1 / Service Desk L1  
**Overall result:** Test-user state, license details, authentication evidence, sign-in events and security-group metadata were inspected. The exercise demonstrates evidence-led L1 investigation and the distinction between authentication and authorization. It does not demonstrate tenant-wide security-policy administration or production identity operations.

## Executive summary

This exercise investigated a test identity in Microsoft Entra ID and connected the observed identity information to a Microsoft 365 sign-in event. The account was visible and enabled. Microsoft 365 Business Premium was assigned and shown as Active; the per-user license view displayed 53 of 53 service plans enabled. Microsoft Authenticator was registered for the test user.

The sign-in log contained successful, failed and interrupted attempts. The successful One Outlook Web event identified Office 365 Exchange Online as its resource and showed that multifactor authentication was required and completed for that event. Conditional Access was shown as not applied to that event. This must not be interpreted as proof that Conditional Access is globally disabled or that MFA is enforced tenant-wide.

A cloud security group, SG-Helpdesk-Lab, was inspected. It was an assigned-membership security group with two user members. No directory roles were found in the inspected group-role view, and no application assignments were found in the inspected application-assignment view. These observations are limited to the inspected views and do not prove the absence of all workload-specific permissions.

## Scope and evidence boundaries

This was a personal test tenant exercise. No customer data or production tenant was involved. Private identifiers, account addresses, tenant identifiers and device details are intentionally omitted.

The report distinguishes:
- **Observed:** visible in the portal during the exercise.
- **Confirmed in lab:** the user confirmed completing the action during the exercise.
- **Not tested:** no practical evidence was collected.
- **Not established:** the observation does not support a broader conclusion.

## Procedure and findings

### 1. Test-user account and license inspection

**Observed**
- The test-user account existed and was enabled.
- Microsoft 365 Business Premium was assigned and displayed as Active.
- The per-user license view showed 53/53 service plans enabled.

**Interpretation**
This supports a basic account-state and license-assignment check. The enabled service-plan count does not prove that every workload is configured correctly or that every client experience works.

**Not established**
- Successful use of every licensed workload.
- OneDrive functionality; it was not positively verified in this exercise.
- Tenant-wide license governance, group-based licensing or automated provisioning.

### 2. Authentication method inspection

**Observed**
- Microsoft Authenticator was registered for the test user.
- The portal displayed a registered authentication method.

**Interpretation**
A registered method is evidence that the account has an authentication method registered. Registration alone does not establish that MFA is required for every sign-in.

### 3. Sign-in log review

The inspected sign-in list showed three One Outlook Web attempts:

| Result | Error code | Interpretation boundary |
|---|---:|---|
| Failure | 50126 | A failed attempt was recorded; root cause was not established from the list alone |
| Interrupted | 50055 | An interrupted attempt was recorded; further event details would be needed |
| Success | 0 | A successful sign-in event was recorded |

For the successful event, the details showed:

| Field | Observed value |
|---|---|
| Application | One Outlook Web |
| Resource | Office 365 Exchange Online |
| Status | Success |
| Authentication requirement | Multifactor authentication |
| Additional authentication detail | MFA completed in Azure AD |
| Conditional Access result | Not applied |
| Continuous Access Evaluation | No |

**Interpretation**
- The successful event confirms that MFA was completed for that particular sign-in.
- The application and resource fields describe different parts of the access path: the application was One Outlook Web and the target resource was Office 365 Exchange Online.
- “Conditional Access: Not applied” describes this event. It does not establish that Conditional Access is disabled tenant-wide.
- The failed and interrupted attempts require their own detailed event analysis before assigning a cause. Do not infer a root cause from status or error code alone.

### 4. Security-group inspection

The group SG-Helpdesk-Lab was inspected.

| Property | Observed value |
|---|---|
| Group type | Security |
| Source | Cloud |
| Membership type | Assigned |
| User members | 2 |
| Nested groups | 0 |
| Devices | 0 |
| Roles in inspected role-assignment view | None found |
| Application assignments in inspected view | None found |

**Interpretation**
- Assigned membership means membership is managed by explicit additions and removals; it is not dynamic membership.
- Group membership is not the same as an Entra directory role.
- No role found in the inspected view does not prove that the group has no permissions elsewhere.
- Application assignment and workload/resource permissions are separate access paths. A group can be a security group without being assigned to an enterprise application or granted access to a SharePoint site.

## Core L1 diagnostic distinctions

### Authentication versus authorization

- **Authentication:** verifies the user's identity — “Who are you?”
- **Authorization:** determines whether the authenticated identity can access a particular resource — “What are you allowed to access?”

If a user signs in successfully but receives Access Denied for one SharePoint site or file, investigate the permissions on that specific resource. Do not default to a password reset.

### Group membership versus access

Keep these concepts separate:
1. Group membership — the user belongs to a group.
2. Directory role — the user or group has an administrative role in Entra ID.
3. Enterprise application assignment — the user or group is assigned to an application, where assignment is used.
4. Workload/resource permission — the user or group is authorized for a specific resource, such as a SharePoint site or file.

One does not automatically imply the others.

## L1 troubleshooting sequence

For a Microsoft 365 sign-in or access complaint:

1. Identify the affected user, application, target resource, device, start time, exact error and business impact.
2. Determine whether the issue affects one user, several users or one specific resource.
3. Check account existence and enabled state using authorized permissions.
4. Confirm the expected license and relevant service plans.
5. Inspect the authentication method and relevant sign-in event.
6. Read the application, resource, status, authentication requirement, authentication details and Conditional Access result as separate fields.
7. If sign-in succeeds but access is denied, inspect the target application's or workload's access-control path.
8. Review audit logs when investigating an administrative change.
9. Record facts, timestamps and checks performed. Do not record passwords, MFA codes, recovery codes, tokens or unnecessary identifiers.
10. Escalate tenant-wide policy, privileged-role, suspicious sign-in and security-control issues to the authorized administrator.

This is an L1 diagnostic workflow. Not every branch was exercised in this lab.

## Evidence matrix

| Competency | Status | Evidence |
|---|---|---|
| Inspect user existence and enabled state | **VERIFIED IN SESSION** | Test account visible and enabled |
| Inspect assigned license | **VERIFIED IN SESSION** | Business Premium shown as Active |
| Inspect service-plan status | **VERIFIED IN SESSION** | 53/53 shown enabled in per-user view |
| Inspect registered authentication method | **VERIFIED IN SESSION** | Authenticator registration visible |
| Interpret one successful MFA sign-in | **VERIFIED IN SESSION** | Event showed MFA requirement and completion |
| Recognize failed/interrupted sign-in events | **VERIFIED IN SESSION** | Three event outcomes observed |
| Establish root cause of failed attempts | **NOT ESTABLISHED** | Detailed root-cause analysis not completed |
| Inspect security-group metadata and membership | **VERIFIED IN SESSION** | Cloud security group, assigned membership, two users |
| Distinguish membership from role assignment | **COVERED** | Inspected role view showed no group role |
| Verify effective workload/resource access | **NOT TESTED** | No controlled resource-permission test |
| Inspect audit-log evidence for these changes | **PARTIAL / NOT COMPLETED IN THIS EXERCISE** | No full audit investigation documented here |
| Configure Conditional Access | **NOT TESTED** | No policy creation or modification |
| Prove tenant-wide MFA enforcement | **NOT TESTED** | One event cannot establish tenant-wide enforcement |
| Verify OneDrive functionality | **NOT TESTED** | No positive functional test recorded |
| AD DS / hybrid identity | **NOT TESTED** | No domain or synchronization exercise |

## Security and privacy handling

- Do not publish private UPNs, tenant IDs, object IDs, device identifiers, IP addresses, passwords, MFA codes, recovery codes or access tokens.
- Do not approve unexpected MFA prompts.
- Do not grant Global Administrator or other privileged roles to solve an unverified access issue.
- Use the minimum authorized permissions needed to inspect the account or resource.
- Preserve exact error text and timestamps while sanitizing identifiers.

## Example ticket note

> Reviewed the affected test identity in Microsoft Entra ID. The account was enabled and the expected Microsoft 365 Business Premium license was shown as Active, with 53/53 service plans enabled in the per-user view. Microsoft Authenticator was registered. The successful One Outlook Web sign-in event showed Office 365 Exchange Online as the resource and confirmed MFA completion for that event. Conditional Access was not applied to this specific event. The SG-Helpdesk-Lab security group showed assigned membership with two user members; no role or application assignment was found in the inspected views. Effective workload permissions and tenant-wide MFA enforcement were not tested.

This is an illustrative lab note, not a customer incident record.

## Final assessment

The exercise provides practical evidence of basic Entra ID account inspection, license/service-plan review, authentication-method inspection, sign-in event interpretation and security-group inspection. Its strongest L1 value is the ability to distinguish identity authentication from resource authorization and to avoid overclaiming what a single portal view or sign-in event proves.

The next useful identity exercise is a controlled resource-access test: assign a test group to a non-sensitive test resource, verify the user's effective access, remove the assignment and verify the resulting change. This would add a distinct authorization proof point rather than repeating account-readiness checks.
