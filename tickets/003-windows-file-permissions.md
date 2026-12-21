# 003: Windows file write denied

**Status:** Personal lab exercise — reproduced and verified

## Symptom

Writing `test` to `C:\Users\Public\Documents\Lab-003\test.txt` as `labuser` failed with an access-denied error.

## Cause

An explicit deny entry was added to `test.txt` for `labuser`, blocking writes even though the local account could write to the file initially.

## Fix

Removed the explicit deny entry on `test.txt` using `icacls C:\Users\Public\Documents\Lab-003\test.txt /remove:d labuser`.

## Evidence

- Baseline: Local user `labuser` could initially write `test` to `C:\Users\Public\Documents\Lab-003\test.txt`.
- After deny rule (`icacls C:\Users\Public\Documents\Lab-003\test.txt /deny labuser:W`): Running `Set-Content C:\Users\Public\Documents\Lab-003\test.txt test -ErrorAction Stop` as `labuser` failed with an access-denied error on `test.txt`.
- After fix (`icacls C:\Users\Public\Documents\Lab-003\test.txt /remove:d labuser`): Running `Set-Content C:\Users\Public\Documents\Lab-003\test.txt test -ErrorAction Stop` as `labuser` succeeded, and `Get-Content C:\Users\Public\Documents\Lab-003\test.txt` returned `test`.

## Troubleshooting playbook (PL)

Ćwiczenie z uprawnieniami Windows ACL — wpis odmowy zapisu (Deny Write) dla konta lokalnego.

1. Utwórz folder testowy

```powershell
New-Item -Path "C:\Users\Public\Documents\Lab-003" -ItemType Directory -Force | Out-Null
```

2. Utwórz plik test.txt z początkową treścią `start`

```powershell
Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "start" -ErrorAction Stop
```

3. Sprawdź uprawnienia pliku przed zmianą

```powershell
icacls "C:\Users\Public\Documents\Lab-003\test.txt"
```

4. Dodaj odmowę zapisu dla labuser

```powershell
icacls "C:\Users\Public\Documents\Lab-003\test.txt" /deny labuser:W
```

5. Sprawdź, czy pojawił się wpis odmowy zapisu

```powershell
icacls "C:\Users\Public\Documents\Lab-003\test.txt"
```

6. Spróbuj zapisać plik jako labuser

Otwórz PowerShell jako labuser. W menu Start kliknij prawym przyciskiem na PowerShell i wybierz „Uruchom jako inny użytkownik”, albo z konsoli administratora wpisz:

```powershell
runas /user:labuser powershell
```

W nowym oknie wykonaj:

```powershell
Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "test" -ErrorAction Stop
```

Oczekiwany wynik: odmowa dostępu.

7. Usuń wpis odmowy dla labuser

Wykonaj ten krok z konta, które ma prawo zmieniać uprawnienia pliku.

```powershell
icacls "C:\Users\Public\Documents\Lab-003\test.txt" /remove:d labuser
```

8. Ponów próbę zapisu jako labuser

Wykonaj ten krok w tym samym oknie PowerShell uruchomionym jako labuser, w którym testowałeś awarię w kroku 6. Dzięki temu wynik przed i po naprawie pochodzi z tych samych warunków.

```powershell
Set-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt" -Value "test" -ErrorAction Stop
```

Oczekiwany wynik: zapis bez błędu, o ile labuser ma uprawnienie do zapisu po usunięciu odmowy.

9. Odczytaj plik i sprawdź wynik

```powershell
Get-Content -Path "C:\Users\Public\Documents\Lab-003\test.txt"
```

Oczekiwany wynik po udanym zapisie: `test`.
