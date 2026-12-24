# 013: Entra ID least-privilege helpdesk role and session revocation

**Status:** Test-tenant exercise — role assignment and session-revocation audit events recorded; functional sign-in/session outcome not independently verified
**Environment:** Microsoft Entra ID test tenant (own lab), cloud-only test user `LabUser01`
**Date:** 16.12.2026
**Level:** L1/L2 helpdesk task

## Scenario

Two routine admin tasks on a lab user:

1. Give the user the smallest built-in role that lets them reset passwords for ordinary users (Helpdesk Administrator, shown as "Administrator pomocy technicznej" in the Polish portal).
2. Revoke the user's sessions, as after a lost device, a suspected leak or offboarding.

No real user was affected.

## Starting point

- The role assignment list for Helpdesk Administrator did not contain LabUser01.
- Two roles in Roles and administrators have similar names. I picked the one whose description says it can reset passwords for non-administrators and which is marked as privileged. The other one deals with support tickets and service health.

## Steps

1. Entra admin center > Roles and administrators > Helpdesk Administrator > Assignments > Add assignments.
2. Select user LabUser01 > confirm.
3. Check LabUser01's Assigned roles: Helpdesk Administrator, scope Directory, assignment path Direct.
4. Users > LabUser01 > Revoke sessions > confirm (clicked twice).
5. Monitoring & health > Audit logs > Refresh, then check the new entries.
6. Cleanup: remove the role assignment after the test.

## Evidence (audit log, 16.12.2026, local time)

| Time | Service | Category | Activity | Status |
|---|---|---|---|---|
| 20:26:37 | Core Directory | RoleManagement | Add member to role | Success |
| 20:27:18 | Core Directory | UserManagement | Update StsRefreshTok... | Success |
| 20:27:18 | Core Directory | UserManagement | Update user | Success |
| 20:27:24 | Core Directory | UserManagement | Update StsRefreshTok... | Success |
| 20:27:24 | Core Directory | UserManagement | Update user | Success |
| 20:33:55 | Core Directory | RoleManagement | Remove member fro... | Success |

Two sets of session entries match the two clicks on Revoke sessions. Activity names are shortened in the portal view.

## What the log entries mean

- `Add member to role` records the role assignment.
- `Update StsRefreshTok...` and `Update user` record the reset of the user's token validity, so refresh tokens issued earlier stop working.
- `Remove member fro...` records the removal of the role during cleanup.
- Entries appeared about one minute after the action. The audit log has some latency, so refresh before concluding that nothing happened.

## Lessons learned

- Give the smallest role that does the job. Helpdesk Administrator is enough for password resets of non-admin users, so Global Administrator is not needed.
- Read the role description. Two roles can have very similar names.
- Helpdesk Administrator is a privileged role, so I removed it after the test.
- Revoke sessions kills refresh tokens and browser sessions. An already issued access token can keep working until it expires.
- Every admin action leaves an audit log entry, which is the proof for the ticket.

## Prevention

Review role assignments regularly, assign roles to groups where possible, remove roles when they are no longer needed, and use a separate admin account for admin work.

## Limitations

- I did not test signing in as LabUser01 after revoking sessions.
- I did not test whether LabUser01 can reset another user's password with the new role.
- Sessions were revoked twice, so the log shows two sets of entries.
- Cloud-only lab account. Synced (hybrid) accounts follow different rules for password and account fixes.

## Related

- `012-entra-password-reset-audit-log.md`: password reset of the same lab user, with its audit entries.

## Screenshots

Role assigned to LabUser01 (state before the cleanup):

![Role assignment: Helpdesk Administrator](images/013-role-assignment.png)

Audit log: role assigned, sessions revoked twice, role removed:

![Audit log](images/013-audit-log.png)
