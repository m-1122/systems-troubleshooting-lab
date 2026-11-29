# 002 — Ubuntu file read denied
Status: Resolved — verified

- Symptom: `cat raport.txt` returned `Permission denied`.
- Cause: `ls -l` showed `--w-------`: the owner had write permission but no read permission.
- Fix: Ran `chmod u+r raport.txt`. The permissions changed to `-rw-------`.
- Evidence:
  - Before fix: `cat raport.txt` returned `Permission denied` (`ls -l` showed `--w-------`).
  - After fix: `chmod u+r raport.txt` updated permissions to `-rw-------`, and running `cat raport.txt` printed `Raport testowy`.

## Playbook — kroki po kolei (Linux chmod brak odczytu `r`)

1. Utwórz plik testowy z początkową zawartością:
   echo "test" > raport.txt

2. Sprawdź aktualne uprawnienia i zawartość pliku:
   ls -l raport.txt
   cat raport.txt

3. Zdejmij bit odczytu (`r`), zostawiając tylko zapis (`w`) dla właściciela (`--w-------`):
   chmod 200 raport.txt
   ls -l raport.txt

4. Sprawdź próbę odczytu — powinno zwrócić `Permission denied`:
   cat raport.txt

5. Przywróć uprawnienia odczytu i zapisu dla właściciela (`rw-------`) i zweryfikuj odczyt:
   chmod 600 raport.txt
   ls -l raport.txt
   cat raport.txt
