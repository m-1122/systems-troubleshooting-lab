# 009: Ubuntu web service failed — nonexistent user in User=

**Status:** Personal lab exercise — reproduced and verified

## Scenario
In Ubuntu-lab, testweb runs as a systemd service (Python HTTP server on 127.0.0.1:8080, `User=marcin`). Before the simulation I confirmed the service worked (`active`, HTTP 200). I then changed `User=marcin` to `User=marcinx` (an account that does not exist), reloaded systemd and restarted the service.

## Symptom and diagnosis
- `systemctl is-active testweb`: `failed`.
- `systemctl show testweb -p Result,ExecMainStatus`: `Result=exit-code`, `ExecMainStatus=217`.
- `journalctl -u testweb -n 3 --no-pager -o cat`: `Main process exited, code=exited, status=217/USER` and `Failed with result 'exit-code'`.
- `systemctl cat testweb`: `User=marcinx`, `ExecStart=/usr/bin/python3 ...` (path unchanged).
- `id marcinx`: `no such user`.
- `ls /usr/bin/python3`: the file exists, so this is not the ticket 008 failure.
- `curl`: `[HTTP 000]`, nothing was listening.

## Root cause
`User=` pointed to an account that does not exist. systemd could not switch the process to that user and aborted the start with status 217/USER before it ran `python3`.

## Fix and verification
I restored the user name, reloaded systemd, cleared the failed state and restarted the service:

    sudo sed -i 's#^User=marcinx$#User=marcin#' /etc/systemd/system/testweb.service
    sudo systemctl daemon-reload
    sudo systemctl reset-failed testweb
    sudo systemctl restart testweb
    sleep 2

Verification:

    grep '^User=' /etc/systemd/system/testweb.service
    systemctl is-active testweb
    ss -ltnp | grep ':8080'
    ps -o user= -p "$(systemctl show testweb -p MainPID --value)"
    curl -i --max-time 3 http://127.0.0.1:8080/

Results: `User=marcin`; `active`; one listener on 127.0.0.1:8080 (python3, PID 1128); the main process runs as `marcin`; HTTP 200 with body `testweb OK`. This verified the endpoint was reachable again from inside the VM.

## Evidence
| Stage | Result |
|---|---|
| Before the failure | `active`, `testweb OK`, HTTP 200, `User=marcin` |
| After the change | `User=marcinx`, `failed` |
| Diagnosis | `ExecMainStatus=217`, `status=217/USER`, `id marcinx`: no such user, `/usr/bin/python3` present, HTTP 000 |
| After the fix | `User=marcin`, `active`, python3 on 127.0.0.1:8080 (PID 1128), process owner `marcin`, HTTP 200 |

## Lessons learned
- Status 217/USER means systemd could not switch to the user from `User=`. Status 203/EXEC (ticket 008) means it could not execute the program. Both end in `failed`, so the status code is what tells them apart.
- The program exists and was never started, so there is no application error in the log. The evidence is in the systemd entries and in the unit file.
- The status code alone is not proof. I confirmed the cause with `id marcinx`.
- After the fix, `active` and HTTP 200 are not enough. `ps -o user=` shows who the process really runs as.

## Prevention
Check that the account exists (`id <name>`) before saving `User=` in a unit file. Verify a change with `systemctl cat` and a test request.

## Limitations
- The server binds only to 127.0.0.1, so a test from the Windows host on port 8080 would not work without a VirtualBox port-forwarding rule.
- The unit file has no [Install] section and the service is not enabled, so it does not start automatically after a VM reboot. This is a known limitation of the lab setup.
- I did not check the port separately before the fix. That the port (ticket 007) was not the cause rests on 217 happening before the program starts.
- The evidence section has no timestamps, because the terminal output was captured without them.

## Troubleshooting playbook (PL)

Cel: wywołać awarię usługi testweb przez nieistniejącego użytkownika w `User=`, zdiagnozować ją po kodzie 217, logach i koncie, naprawić i potwierdzić tym samym testem.

Wykonuj polecenia w Ubuntu-lab jako zwykły użytkownik, używając sudo tylko tam, gdzie jest podane. Zakładam, że testweb jest już skonfigurowany (patrz wpisy 004, 007 i 008).

### 1. Test przed awarią i kopia zapasowa

    sudo systemctl restart testweb
    sleep 2
    systemctl is-active testweb
    curl -i --max-time 3 http://127.0.0.1:8080/
    grep -E 'User=|ExecStart' /etc/systemd/system/testweb.service

Oczekiwany wynik: `active`, `HTTP/1.0 200 OK` z treścią `testweb OK`, `User=marcin`. Nie przechodź dalej, dopóki ten test nie przejdzie. Dopiero po nim zrób kopię:

    sudo cp /etc/systemd/system/testweb.service /etc/systemd/system/testweb.service.bak

### 2. Symulacja awarii

    sudo sed -i 's#^User=marcin$#User=marcinx#' /etc/systemd/system/testweb.service
    grep '^User=' /etc/systemd/system/testweb.service
    sudo systemctl daemon-reload
    sudo systemctl restart testweb
    sleep 2
    systemctl is-active testweb

`sed` zmienia użytkownika na konto, które nie istnieje. `grep` sprawdza, czy zmiana weszła (oczekiwane `User=marcinx`). `daemon-reload` każe systemd przeczytać zmieniony plik. Oczekiwany wynik końcowy: `failed`.

### 3. Diagnoza

    systemctl show testweb -p Result,ExecMainStatus
    journalctl -u testweb -n 3 --no-pager -o cat
    systemctl cat testweb | grep -E 'User=|ExecStart'
    id marcinx 2>&1
    ls /usr/bin/python3
    curl -i --max-time 3 http://127.0.0.1:8080/

Oczekiwany wynik: `Result=exit-code`, `ExecMainStatus=217`, w logu `status=217/USER`, w konfiguracji `User=marcinx`, `id` zwraca `no such user`, `ls` pokazuje istniejący `/usr/bin/python3`, a `curl` kończy się błędem połączenia (7).

Wniosek: program istnieje, więc to nie literówka w ścieżce (008). Brakuje konta, pod którym ma działać proces.

### 4. Naprawa i weryfikacja

    sudo sed -i 's#^User=marcinx$#User=marcin#' /etc/systemd/system/testweb.service
    sudo systemctl daemon-reload
    sudo systemctl reset-failed testweb
    sudo systemctl restart testweb
    sleep 2

Weryfikacja:

    grep '^User=' /etc/systemd/system/testweb.service
    systemctl is-active testweb
    ss -ltnp | grep ':8080'
    ps -o user= -p "$(systemctl show testweb -p MainPID --value)"
    curl -i --max-time 3 http://127.0.0.1:8080/

Kryterium naprawy: `User=marcin`, `active`, jeden proces `python3` na `127.0.0.1:8080`, właściciel procesu `marcin` i `HTTP/1.0 200 OK` z treścią `testweb OK`.

### 5. Powrót do stanu wyjściowego (rollback)

Jeśli naprawa nie wychodzi, przywróć kopię:

    sudo cp /etc/systemd/system/testweb.service.bak /etc/systemd/system/testweb.service
    sudo systemctl daemon-reload
    sudo systemctl restart testweb

Wyniki terminala z każdego etapu są dowodem. Ten playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
