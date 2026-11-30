# 003 — Windows file write denied
Status: Resolved — verified

- Symptom: Writing `test` to `C:\Users\Public\Documents\Lab-003\test.txt` as `labuser` failed with an access-denied error.
- Cause: An explicit deny entry was added to `test.txt` for `labuser`, blocking writes even though the local account could write to the file initially.
- Fix: Removed the explicit deny entry on `test.txt` using `icacls C:\Users\Public\Documents\Lab-003\test.txt /remove:d labuser`.
- Evidence:
  - Baseline: Local user `labuser` could initially write `test` to `C:\Users\Public\Documents\Lab-003\test.txt`.
  - After deny rule (`icacls C:\Users\Public\Documents\Lab-003\test.txt /deny labuser:W`): Running `Set-Content C:\Users\Public\Documents\Lab-003\test.txt test -ErrorAction Stop` as `labuser` failed with an access-denied error on `test.txt`.
  - After fix (`icacls C:\Users\Public\Documents\Lab-003\test.txt /remove:d labuser`): Running `Set-Content C:\Users\Public\Documents\Lab-003\test.txt test -ErrorAction Stop` as `labuser` succeeded, and `Get-Content C:\Users\Public\Documents\Lab-003\test.txt` returned `test`.

## Playbook — kroki po kolei (Windows ACL Deny Write)

1. Utwórz folder testowy i plik z początkową zawartością:
   New-Item -Path "C:\Users\Public\Documents\Lab-003" -ItemType Directory -Force | Out-Null
   Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "start" -ErrorAction Stop

2. Sprawdź aktualne uprawnienia (ACL) przed blokadą:
   icacls "C:\Users\Public\Documents\Lab-003\test.txt"

3. Dodaj jawną odmowę zapisu (Deny Write) dla użytkownika labuser:
   icacls "C:\Users\Public\Documents\Lab-003\test.txt" /deny labuser:W

4. Sprawdź wpis odmowy i przetestuj próbę zapisu (powinien wystąpić błąd odmowy dostępu):
   icacls "C:\Users\Public\Documents\Lab-003\test.txt"
   Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "test" -ErrorAction Stop

5. Usuń wpis Deny dla labuser (/remove:d) i zweryfikuj zapis oraz odczyt:
   icacls "C:\Users\Public\Documents\Lab-003\test.txt" /remove:d labuser
   Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "test" -ErrorAction Stop
   Get-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt"
