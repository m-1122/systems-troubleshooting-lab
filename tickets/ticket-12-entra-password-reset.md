012: Entra ID user cannot sign in, password reset by admin and verified in audit logs
Status: Resolved — verified in audit log (sign-in test not performed)

## Scenario
In a Microsoft Entra ID test tenant I simulated a typical helpdesk request: "a user needs a new password". The test user Miszel (type Member, created 15.12.2026 22:13) had one group membership, no assigned roles and no licenses. I reset the password in the Entra admin center and checked the result in the audit log.
The test used a lab account in my own tenant. No real user was affected.

## Symptom and diagnosis
- Entra admin center > Users > Miszel > Overview: account exists, type Member, 1 group membership, 0 roles, 0 licenses.
- Nothing suggested a deleted or disabled object, so a password reset was the right first action.
- Before the reset, the audit log already showed the account history: Add member to group (15.12.2026, 22:21:07) and a self-service Change password (22:23:28) by the user.

## Root cause
Scenario-based, not a real fault: the user needs a new password (forgotten or expired password). In production I would first confirm the caller's identity, then check whether the account is blocked, and only then reset.

## Fix and verification
1. Users > Miszel > Reset password > confirm.
2. The panel showed "Password was reset" and a temporary password, to be given to the user through a verified channel. The password is not stored in this ticket.
3. Verification in Users > Miszel > Audit logs (filter: last 7 days):
- Reset user password: Success
- Update PasswordProfile (2 entries): Success
- Update user: Success
- Update StsRefreshTokens: Success (same second, 16.12.2026, 00:44:25)
4. Audit log detail for Reset user password:
- Activity: Category UserManagement, Status success
- Initiated by (actor): Application "Microsoft password reset service" (not my account name)
- Target: User, object ID matches the profile page, UPN of the test user

## Evidence
| Time | Activity | Result |
|---|---|---|
| 15.12.2026 22:21:07 | Add member to group | Success |
| 15.12.2026 22:23:28 | Change password (self-service) | Success |
| 16.12.2026 00:44:25 | Reset user password | Success |
| 16.12.2026 00:44:25 | Update PasswordProfile, Update user, Update StsRefreshTokens | Success |

## Lessons learned
- The audit log is the proof of a helpdesk action: what was done, to whom, when and with what result.
- Admin portal resets can appear with the Microsoft password reset service as the actor. To find who did it, check related entries and the correlation ID.
- The five entries from one reset share a single time stamp, so one click produces several log lines.
- The temporary password is shown once and should never be pasted into a ticket or a screenshot.

## Prevention
Enable self-service password reset (SSPR) so that routine resets do not need an admin. Require identity verification before every reset and force a password change at first sign-in.

## Limitations
I did not test signing in with the temporary password. I did not revoke sessions, so I cannot confirm what the Update StsRefreshTokens entry changed for active sessions. The test used a cloud-only lab account, not a hybrid on-premises AD user, where the reset would need password writeback.

## Troubleshooting playbook (PL)
Cel: wykonać reset hasła użytkownika w Entra ID i potwierdzić go w dzienniku inspekcji.
Wykonuj kroki na koncie testowym, nie na koncie produkcyjnym.
1. Stan wyjściowy
Entra admin center > Użytkownicy > wybrany użytkownik > Przegląd.
Oczekiwany wynik: konto istnieje, typ Członek, widoczne grupy, role i licencje.
2. Reset
Resetuj hasło > potwierdź.
Oczekiwany wynik: komunikat „Hasło zostało zresetowane" i hasło tymczasowe.
3. Weryfikacja
Dzienniki inspekcji > filtr Ostatnie 7 dni.
Oczekiwany wynik: wpis Reset user password ze stanem Success oraz powiązane wpisy Update PasswordProfile i Update user.
4. Szczegóły
Kliknij wiersz Reset user password > Aktywność, Miejsca docelowe.
Oczekiwany wynik: poprawne konto docelowe i identyfikator zgodny ze stroną profilu.
5. Sprzątanie
Hasło tymczasowe zmienia się przy pierwszym logowaniu. Nie zapisuj go w repozytorium.
Zrzuty ekranu przed publikacją: zasłoń hasło, identyfikator obiektu i domenę z adresem e-mail.
