# 002 — Ubuntu file read denied
Status: Resolved — verified

- Symptom: `cat raport.txt` returned `Permission denied`.
- Cause: `ls -l` showed `--w-------`: the owner had write permission but no read permission.
- Fix: Ran `chmod u+r raport.txt`. The permissions changed to `-rw-------`.
- Evidence:
  - Before fix: `cat raport.txt` returned `Permission denied` (`ls -l` showed `--w-------`).
  - After fix: `chmod u+r raport.txt` updated permissions to `-rw-------`, and running `cat raport.txt` printed `Raport testowy`.

## Troubleshooting playbook (PL)

1. Utwórz plik testowy z treścią `test`.

   ```bash
   echo "test" > raport.txt
   ```

2. Sprawdź początkowe uprawnienia pliku.

   ```bash
   ls -l raport.txt
   ```

3. Odczytaj plik. Oczekiwany wynik: `test`.

   ```bash
   cat raport.txt
   ```

4. Ustaw właścicielowi tylko prawo zapisu. Grupa i pozostali nie dostają żadnych uprawnień.

   ```bash
   chmod 200 raport.txt
   ```

5. Sprawdź zmianę uprawnień. Oczekiwany wynik na początku linii: `--w-------`.

   ```bash
   ls -l raport.txt
   ```

6. Spróbuj odczytać plik. Oczekiwany wynik: `Permission
