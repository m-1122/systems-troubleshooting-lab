# 013: Entra ID least-privilege role for helpdesk and session revocation

Status: Resolved — verified in audit log

## Scenario

In a Microsoft Entra ID test tenant I simulated two routine admin tasks on the test user Miszel: revoking the user's sessions (as after a lost device or a suspected leak) and assigning the built-in Helpdesk Administrator role (shown as "Administrator pomocy technicznej" in the Polish portal), which follows least privilege. The test used a lab account in my own tenant. No real user was affected.

## Symptom and diagnosis

- Before the role assignment, the user had 0 assigned roles.
- In Roles and administrators two roles have a similar name. I chose the one described as able to reset passwords for users who are not administrators. It is marked as privileged. The other one only reads service health and manages support tickets.
- The role list for the role showed no assignment for Miszel before the change (search for "Miszel" returned no assignments).

## Root cause

Scenario-based, not a real fault: a helpdesk account needs enough permissions to reset passwords of ordinary users, and a user's sessions have to be ended on demand.

## Fix and verification

1. Users > Miszel > Revoke sessions > confirm. Result in the audit log on 16.12.2026 at 00:45:53: Update user and Update StsRefreshTok... (both Success).
2. Roles and administrators > Administrator pomocy technicznej (Helpdesk Administrator) > Add assignments > Miszel > Add.
3. Role assignments list now shows Miszel: type User, scope Directory.
4. Audit log on 16.12.2026 at 20:26:37: Add member to role, category RoleManagement, status Success.

## Evidence

| Time | Activity | Category | Result |
|---|---|---|---|
| 16.12.2026 00:45:53 | Update StsRefreshTok... | UserManagement | Success |
| 16.12.2026 00:45:53 | Update user | UserManagement | Success |
| 16.12.2026 20:26:37 | Add member to role | RoleManagement | Success |

## Lessons learned

- Give the smallest role that does the job. Helpdesk Administrator resets passwords for non-admin users, so Global Administrator is not needed.
- Two roles can have similar names. Read the description before assigning.
- Revoking sessions invalidates refresh tokens and forces a new sign-in. Use it after a lost device, a leak or offboarding.
- Every admin action leaves an audit log entry, which is the proof for the ticket.

## Prevention

Review role assignments regularly, assign roles to a group where possible, remove a role when the task ends, and use a separate admin account for admin tasks.

## Limitations

I did not test signing in as Miszel after the revocation. I did not test whether Miszel can reset another user's password with the new role. The sessions were revoked before the role was assigned, so the log shows two separate actions in that order. The test used a cloud-only lab account.

## Troubleshooting playbook (PL)

Cel: nadać użytkownikowi rolę o najmniejszych uprawnieniach i odwołać jego sesje.

### 1. Stan wyjściowy

Użytkownik > Przypisane role. Oczekiwany wynik: brak ról.

### 2. Odwołanie sesji

Użytkownik > Odwołaj sesje > potwierdź. Oczekiwany wynik: komunikat o powodzeniu.

### 3. Przypisanie roli

Role i administratorzy > Administrator pomocy technicznej (opis: może resetować hasła użytkownikom niebędącym administratorami) > Dodaj przypisania > wybierz użytkownika > Dodaj. Oczekiwany wynik: użytkownik na liście przypisań roli.

### 4. Weryfikacja

Dzienniki inspekcji > Odśwież. Oczekiwany wynik: wpisy Update StsRefreshTok..., Update user oraz Add member to role ze stanem Success.

### 5. Sprzątanie

Po teście możesz usunąć rolę (Usuń przypisania). Przed publikacją zrzutów zasłoń identyfikator obiektu i adres e-mail.
