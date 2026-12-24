# 012: Entra ID user needs a password reset, done by admin and verified in audit logs

**Status:** Test-tenant exercise — password-reset audit event verified; sign-in test not performed

## Scenario

In a Microsoft Entra ID test tenant I simulated a typical helpdesk request: "a user needs a new password". The test user LabUser01 (type Member, created 15.12.2026 22:13) had one group membership, no assigned roles and no licenses. I reset the password in the Entra admin center and checked the result in the audit log.

The test used a lab account in my own tenant. No real user was affected.

## Symptom and diagnosis

- Entra admin center > Users > LabUser01 > Overview: the account exists, type Member, 1 group membership, 0 roles, 0 licenses.
- Nothing suggested a deleted or disabled object, so a password reset was the right first action.
- Before the reset, the audit log already showed the account history: Add member to group (15.12.2026, 22:21:07) and a self-service Change password by the user (22:23:28).

## Root cause

Scenario-based, not a real fault: the user needs a new password (forgotten or expired). In production I would first confirm the caller's identity, then check whether the account is blocked, and only then reset the password.

## Fix and verification

1. Users > LabUser01 > Reset password > confirm.
2. The panel showed "Password was reset" and a temporary password. In production it is given to the user through a verified channel. The password is not stored in this ticket.
3. Verification in Users > LabUser01 > Audit logs (filter: last 7 days). Five entries appeared at 16.12.2026, 00:44:25, all with status Success:
   - Reset user password
   - Update PasswordProfile (2 entries)
   - Update user
   - Update StsRefreshTokens
4. Audit log details of Reset user password:
   - Category: UserManagement, status: success
   - Initiated by (actor): application "Microsoft password reset service", not my account name
   - Target: type User, object ID matches the profile page, UPN of the test user

## Evidence

| Time | Activity | Result |
|---|---|---|
| 15.12.2026 22:21:07 | Add member to group | Success |
| 15.12.2026 22:23:28 | Change password (self-service) | Success |
| 16.12.2026 00:44:25 | Reset user password | Success |
| 16.12.2026 00:44:25 | Update PasswordProfile (x2), Update user, Update StsRefreshTokens | Success |

## Lessons learned

- The audit log is the proof of a helpdesk action: what was done, to whom, when and with what result.
- A reset from the admin portal can show the Microsoft password reset service as the actor. To find who did it, check related entries and the correlation ID.
- One reset produces several log entries with the same time stamp.
- The temporary password is shown once. It does not belong in a ticket or a screenshot.

## Prevention

Enable self-service password reset (SSPR), so routine resets do not need an admin. Verify the caller's identity before every reset and require a password change at first sign-in.

## Limitations

- I did not test signing in with the temporary password.
- I did not revoke sessions, so I cannot say what the Update StsRefreshTokens entry changed for active sessions.
- The test used a cloud-only lab account. A hybrid user synced from on-premises AD would need password writeback for the same reset.

## Troubleshooting playbook (PL)

Cel: wykonać reset hasła użytkownika w Entra ID i potwierdzić go w dzienniku inspekcji.

Wykonuj kroki na koncie testowym, nie na koncie produkcyjnym.

### 1. Stan wyjściowy

Entra admin center > Użytkownicy > wybrany użytkownik > Przegląd.

Oczekiwany wynik: konto istnieje, typ Członek, widoczne grupy, role i licencje.

### 2. Reset

Resetuj hasło > potwierdź.

Oczekiwany wynik: komunikat „Hasło zostało zresetowane" i hasło tymczasowe.

### 3. Weryfikacja

Dzienniki inspekcji > filtr Ostatnie 7 dni.

Oczekiwany wynik: wpis Reset user password ze stanem Success oraz powiązane wpisy Update PasswordProfile i Update user.

### 4. Szczegóły

Kliknij wiersz Reset user password > zakładki Aktywność i Miejsca docelowe.

Oczekiwany wynik: poprawne konto docelowe, a identyfikator zgadza się ze stroną profilu.

### 5. Sprzątanie

Nie zapisuj hasła tymczasowego w repozytorium. Przed publikacją zrzutów ekranu zasłoń hasło, identyfikator obiektu i domenę z adresem e-mail.

Wyniki z dziennika inspekcji są dowodem. Ten playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
