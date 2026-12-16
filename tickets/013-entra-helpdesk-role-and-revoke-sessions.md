# 013: Entra ID least-privilege role for helpdesk and session revocation

Status: Resolved — verified in audit log

## Scenario

In a Microsoft Entra ID test tenant I simulated two routine admin tasks: giving the test user Miszel the Helpdesk Administrator role (least privilege, instead of Global Administrator) and revoking the user's sessions, as after a lost device or a suspected leak. The test used a lab account in my own tenant. No real user was affected.

## Symptom and diagnosis

- Before: Users > Miszel > Assigned roles showed 0 roles.
- The Helpdesk Administrator role is meant for resetting passwords of non-admin users, so it fits a helpdesk task without full admin rights.

## Root cause

Scenario-based, not a real fault: a helpdesk account needs enough permissions to reset passwords, and a user's sessions must be ended on demand.

## Fix and verification

1. Roles and administrators > Helpdesk Administrator > Add assignments > Miszel > Add.
2. Users > Miszel > Assigned roles: [what you see, e.g. Helpdesk Administrator, assignment type].
3. Users > Miszel > Revoke sessions > confirm.
4. Audit logs after refresh:
- [role assignment entry, time, status]
- [session revocation entry (Update StsRefreshTokens), time, status]

## Evidence

| Time | Activity | Result |
|---|---|---|
| [time] | [role assignment activity] | [Success] |
| [time] | [session revocation activity] | [Success] |

## Lessons learned

- Give the smallest role that does the job. Helpdesk Administrator resets passwords for non-admin users, so Global Administrator is not needed.
- Revoking sessions forces a new sign-in. Use it after a lost device, a leak or offboarding.
- Every admin action leaves an audit log entry, which is the proof for the ticket.

## Prevention

Review role assignments regularly, assign roles to a group where possible, and remove a role when the task ends.

## Limitations

I did not test the sign-in of the test user after the revocation, and I did not test whether Miszel can reset another user's password with the new role. The test used a cloud-only lab account.

## Troubleshooting playbook (PL)

Cel: nadać użytkownikowi rolę o najmniejszych uprawnieniach i odwołać jego sesje.

### 1. Stan wyjściowy

Użytkownik > Przypisane role. Oczekiwany wynik: brak ról.

### 2. Przypisanie roli

Role i administratorzy > Helpdesk Administrator > Dodaj przypisania > wybierz użytkownika > Dodaj. Oczekiwany wynik: rola widoczna na profilu.

### 3. Odwołanie sesji

Użytkownik > Odwołaj sesje > potwierdź. Oczekiwany wynik: komunikat o powodzeniu.

### 4. Weryfikacja

Dzienniki inspekcji > Odśwież. Oczekiwany wynik: wpisy o przypisaniu roli i unieważnieniu tokenów ze statusem Success.

### 5. Sprzątanie

Po teście możesz usunąć rolę z profilu. Przed publikacją zrzutów zasłoń identyfikator obiektu i adres e-mail.
