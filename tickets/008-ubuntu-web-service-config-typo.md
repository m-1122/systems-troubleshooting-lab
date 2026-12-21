# 008: Ubuntu web service failed — typo in ExecStart path

**Status:** Personal lab exercise — reproduced and verified

## Scenario
In Ubuntu-lab, `testweb` runs as a systemd service (Python HTTP server on
127.0.0.1:8080). Before the simulation I backed up the unit file
(`testweb.service.bak`), confirmed the service worked, then stopped it,
introduced a typo in the `ExecStart` program path (`/usr/bin/python3` ->
`/usr/bin/pythn3`), reloaded systemd and started the service.

## Symptom and diagnosis
- `systemctl status testweb --no-pager`: `Active: failed (Result: exit-code)`,
  `Duration: 3ms`, `status=203/EXEC`.
- `journalctl -u testweb -n 20 --no-pager`: only systemd entries
  (`Main process exited, code=exited, status=203/EXEC`). There is no Python
  traceback, because the program never started.
- `systemctl cat testweb` showed `ExecStart=/usr/bin/pythn3 ...`.
- `ls -l /usr/bin/pythn3`: `No such file or directory`.
- `curl -i --max-time 3 http://127.0.0.1:8080/`: error (7), nothing was listening.

## Root cause
The `ExecStart` line pointed to a program that does not exist
(`/usr/bin/pythn3`), so systemd could not execute it and the service exited
within 3 ms with status 203/EXEC.

## Fix and verification
I corrected the path in the unit file, reloaded systemd, cleared the failed
state and started the service:

```bash
sudo sed -i 's#/usr/bin/pythn3#/usr/bin/python3#' /etc/systemd/system/testweb.service
sudo systemctl daemon-reload
sudo systemctl reset-failed testweb
sudo systemctl start testweb
sleep 2
```

Verification:

```bash
systemctl cat testweb
systemctl is-active testweb
ss -ltnp | grep ':8080'
curl -i --max-time 3 http://127.0.0.1:8080/
```

Results: `ExecStart` shows `/usr/bin/python3`; `active`; one listener on
127.0.0.1:8080 (`python3`, PID 1245); `HTTP/1.0 200 OK`, `Content-Length: 11`,
body `testweb OK`. This verified the endpoint was reachable again from inside the VM.

## Timeline (UTC, 4 Dec 2026)
| Time | Event |
|---|---|
| 15:28:07 | Before the failure: `GET /` returned 200 (service PID 1117) |
| 15:29:38 | Service stopped |
| 15:29:39 | Service started with typo, fails in 3 ms (203/EXEC, PID 1183) |
| 15:30:35 | After fix: 200 with `testweb OK` (service PID 1245) |

## Lessons learned
- Status 203/EXEC means systemd could not execute the program. Check the
  path in `ExecStart` with `systemctl cat` and `ls -l`.
- A failure like this leaves no application error in the log; the evidence
  is in the systemd entries and in the unit file itself.
- After editing a unit file, `daemon-reload` is required before systemd
  uses the change.
- `start` returns before the server listens. Wait a moment (`sleep 2`)
  before the first `curl`; an immediate request can fail with error (7)
  even though the service is `active`.

## Prevention
Keep a backup of the unit file before editing it, and verify a change with
`systemctl cat` and a test request.

## Limitations
- The server binds only to 127.0.0.1, so a test from the Windows host on
  port 8080 would not work without a VirtualBox port-forwarding rule.
- The unit file has no `[Install]` section and the service is not enabled,
  so it does not start automatically after a VM reboot. This is a known
  limitation of the lab setup.

---

## Troubleshooting playbook (PL)

**Cel:** wywołać awarię usługi `testweb` przez literówkę w pliku `.service`,
zdiagnozować ją po logach i pliku konfiguracji, naprawić i potwierdzić to
tym samym testem.

Wykonuj polecenia w Ubuntu-lab jako zwykły użytkownik, używając `sudo` tylko
tam, gdzie jest podane. Zakładam, że `testweb` jest już skonfigurowany
(patrz wpisy 004 i 007).

### 1. Kopia zapasowa i test przed awarią
```bash
sudo cp /etc/systemd/system/testweb.service /etc/systemd/system/testweb.service.bak
sudo systemctl start testweb
sleep 2
systemctl is-active testweb
curl -i --max-time 3 http://127.0.0.1:8080/
```
Oczekiwany wynik: `active`, `HTTP/1.0 200 OK` i treść `testweb OK`. Nie
przechodź dalej, dopóki ten test nie przejdzie.

### 2. Symulacja awarii
```bash
sudo systemctl stop testweb
sudo sed -i 's#/usr/bin/python3#/usr/bin/pythn3#' /etc/systemd/system/testweb.service
sudo systemctl daemon-reload
sudo systemctl start testweb
sleep 2
```
Drugie polecenie wstawia literówkę w ścieżce programu. `daemon-reload` każe
systemd przeczytać zmieniony plik.

### 3. Diagnoza
```bash
systemctl status testweb --no-pager
journalctl -u testweb -n 20 --no-pager
systemctl cat testweb
ls -l /usr/bin/pythn3
curl -i --max-time 3 http://127.0.0.1:8080/
```
Oczekiwany wynik: `failed` ze statusem `203/EXEC`, w `systemctl cat` ścieżka
`pythn3`, `ls` zwraca `No such file or directory`, a `curl` błąd `(7)`.

### 4. Naprawa i weryfikacja
```bash
sudo sed -i 's#/usr/bin/pythn3#/usr/bin/python3#' /etc/systemd/system/testweb.service
sudo systemctl daemon-reload
sudo systemctl reset-failed testweb
sudo systemctl start testweb
sleep 2
```
Weryfikacja:
```bash
systemctl cat testweb
systemctl is-active testweb
ss -ltnp | grep ':8080'
curl -i --max-time 3 http://127.0.0.1:8080/
```
Kryterium naprawy: poprawna ścieżka w pliku, `active`, jeden proces na porcie
i `HTTP/1.0 200 OK` z treścią `testweb OK`.

Awaria nie powiodła się, jeśli kopia zapasowa jest potrzebna do powrotu:
```bash
sudo cp /etc/systemd/system/testweb.service.bak /etc/systemd/system/testweb.service
sudo systemctl daemon-reload
```

Wyniki terminala z każdego etapu są dowodem. Ten playbook opisuje kroki
i oczekiwane wyniki, nie zapis konkretnego wykonania.
