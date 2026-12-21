# 002: Ubuntu file read denied

**Status:** Personal lab exercise — reproduced and verified

## Symptom

`cat raport.txt` returned `Permission denied`.

## Cause

`ls -l` showed `--w-------`: the owner had write permission but no read permission.

## Fix

Ran `chmod u+r raport.txt`. The permissions changed to `-rw-------`.

## Evidence

- Before fix: `cat raport.txt` returned `Permission denied` (`ls -l` showed `--w-------`).
- After fix: `chmod u+r raport.txt` updated permissions to `-rw-------`, and running `cat raport.txt` printed `Raport testowy`.

## Troubleshooting playbook (PL)

Poniżej są kroki wykonane w Ubuntu-lab. Plik `raport.txt` już istniał.

1. Spróbuj odczytać plik

Wynik przed naprawą: `Permission denied`.

```bash
cat raport.txt
```

2. Sprawdź uprawnienia

Wynik: `--w-------`, czyli właściciel miał prawo zapisu, ale nie odczytu.

```bash
ls -l raport.txt
```

3. Dodaj właścicielowi brakujące prawo odczytu

```bash
chmod u+r raport.txt
```

4. Sprawdź uprawnienia po zmianie

Wynik: `-rw-------`.

```bash
ls -l raport.txt
```

5. Powtórz odczyt

Plik wyświetlił `Raport testowy`, co potwierdziło naprawę.

```bash
cat raport.txt
```
