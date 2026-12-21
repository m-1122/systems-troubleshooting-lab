# 005: Ubuntu — Incorrect IP Address in /etc/hosts

**Status:** Personal lab exercise — reproduced and verified

Environment: Ubuntu-lab VM

## Symptom

`test.local` resolved to `192.0.2.10` instead of the expected local address `127.0.0.1`.

## Diagnosis

`getent ahostsv4 test.local` returned `192.0.2.10`. A search of `/etc/hosts` found the incorrect mapping on line 10: `192.0.2.10 test.local`.

## Resolution

Replaced the incorrect mapping in `/etc/hosts` with `127.0.0.1 test.local`.

## Verification

Ran the same command before and after the change: `getent ahostsv4 test.local`.

| Test | Observed IPv4 address |
|---|---|
| Before the fix | 192.0.2.10 |
| After the fix | 127.0.0.1 |

The retest confirmed local name resolution. No application connectivity test was performed.

## Troubleshooting playbook (PL)

Poniżej są kroki wykonane w Ubuntu-lab.

1. Sprawdź, jaki adres zwraca system

```bash
getent ahostsv4 test.local
```

Przed naprawą w pierwszej kolumnie pojawił się błędny adres `192.0.2.10`.

2. Znajdź wpis w pliku `/etc/hosts`

```bash
grep -nF 'test.local' /etc/hosts
```

Polecenie wyszukuje `test.local` i pokazuje numer linii. W tym przypadku błędny wpis był w linii 10.

3. Otwórz plik do edycji

```bash
sudo nano /etc/hosts
```

Zastąp błędny wpis poniższą linią. To treść wpisu, nie komenda:

```text
127.0.0.1 test.local
```

Zapisz: `Ctrl+O` → `Enter`. Wyjdź: `Ctrl+X`.

4. Powtórz dokładnie ten sam test

```bash
getent ahostsv4 test.local
```

Po naprawie w pierwszej kolumnie pojawił się `127.0.0.1`. To potwierdziło, że `test.local` wskazuje właściwy adres.
