# 002 — Ubuntu file read denied
Status: Resolved — verified

- Symptom: `cat raport.txt` returned `Permission denied`.
- Cause: `ls -l` showed `--w-------`: the owner had write permission but no read permission.
- Fix: Ran `chmod u+r raport.txt`. The permissions changed to `-rw-------`.
- Evidence:
  - Before fix: `cat raport.txt` returned `Permission denied` (`ls -l` showed `--w-------`).
  - After fix: `chmod u+r raport.txt` updated permissions to `-rw-------`, and running `cat raport.txt` printed `Raport testowy`.
## Troubleshooting playbook (PL)

Poniżej są kroki wykonane w `Ubuntu-lab`. Plik `raport.txt` już istniał.

1. Spróbowałem odczytać plik. Wynik: `Permission denied`.

   ```bash
   cat raport.txt
   ```

2. Sprawdziłem uprawnienia. Wynik: `--w-------`, czyli właściciel
   miał prawo zapisu, ale nie odczytu.

   ```bash
   ls -l raport.txt
   ```

3. Dodałem właścicielowi brakujące prawo odczytu.

   ```bash
   chmod u+r raport.txt
   ```

4. Sprawdziłem uprawnienia po zmianie. Wynik: `-rw-------`.

   ```bash
   ls -l raport.txt
   ```

5. Powtórzyłem odczyt. Plik wyświetlił `Raport testowy`, co
   potwierdziło naprawę.

   ```bash
   cat raport.txt
   ```
