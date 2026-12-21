# 007: Ubuntu web service failed — port 8080 already in use

**Status:** Personal lab exercise — reproduced and verified

## Scenario
In Ubuntu-lab, `testweb` runs as a systemd service (Python HTTP server on
127.0.0.1:8080). Before the simulation, the service was stopped and a second,
manually started Python HTTP server (`--directory /tmp`, PID 1511) was left
running in the background on the same address and port. I then started
`testweb.service`.

## Symptom and diagnosis
- `systemctl status testweb --no-pager`: `Active: failed (Result: exit-code)`,
  `Duration: 117ms`, `status=1/FAILURE`.
- The log showed `OSError: [Errno 98] Address already in use` raised in
  `server_bind`.
- `ss -ltnp | grep ':8080'` showed the port held by `python3` (PID 1511),
  which matched the background job from `jobs -l`.
- A request to the endpoint during the failure returned `HTTP/1.0 200 OK`,
  but the body was a directory listing of `/tmp` (`Content-Length: 1665`),
  not `testweb OK`. The 200 status came from the wrong process.

## Root cause
A manually started Python process (PID 1511) occupied 127.0.0.1:8080 before
`testweb.service` started, so the service could not bind and exited after 117 ms.

## Fix and verification
I stopped only the conflicting process, cleared the failed state and started the service:

```bash
kill %1
sudo systemctl reset-failed testweb
sudo systemctl start testweb
```

Verification:

```bash
systemctl is-active testweb
ss -ltnp | grep ':8080'
curl -i --max-time 3 http://127.0.0.1:8080/
```

Results: `active`; one listener on 127.0.0.1:8080 (`python3`, PID 1607,
the new service process); `HTTP/1.0 200 OK`, `Content-Length: 11`, body
`testweb OK`. This verified the endpoint was reachable again from inside the VM.

## Timeline (UTC, 3 Dec 2026)
| Time | Event |
|---|---|
| 18:15:46 | `index.html` last modified (`Last-Modified` header) |
| 18:15:55 | `testweb.service` fails after 117 ms, Errno 98 |
| 18:16:05 | `curl` returns 200 with `/tmp` listing (1665 B) |
| 18:17:25 | After fix: 200 with `testweb OK` (11 B) |

## Lessons learned
- HTTP 200 does not prove the right service answered. Check the response
  body and the process holding the port.
- `active` alone is not proof of recovery; the same `curl` test must pass.

## Prevention
Before starting a service, check the port: `ss -ltnp | grep ':8080'`.

## Limitations
- The server binds only to 127.0.0.1, so a test from the Windows host on
  port 8080 would not work without a VirtualBox port-forwarding rule.
- The unit file has no `[Install]` section and the service is not enabled,
  so it does not start automatically after a VM reboot. This is a known
  limitation of the lab setup.

---

## Troubleshooting playbook (PL)

**Cel:** sprawdzić, czy lokalny serwer HTTP działa, wywołać konflikt portu,
znaleźć proces, który go zajmuje, naprawić usługę i potwierdzić to tym samym
testem.

Wykonuj polecenia w Ubuntu-lab jako zwykły użytkownik, używając `sudo` tylko
tam, gdzie jest podane. Jeśli `testweb` jest już skonfigurowany, pomiń
przygotowanie i przejdź do „Test przed awarią”.

### 1. Przygotowanie labu
```bash
mkdir -p "$HOME/testweb"
printf 'testweb OK\n' > "$HOME/testweb/index.html"
```
```bash
sudo tee /etc/systemd/system/testweb.service >/dev/null <<EOF
[Service]
User=$USER
ExecStart=/usr/bin/python3 -m http.server 8080 --bind 127.0.0.1 --directory "$HOME/testweb"
EOF
```
```bash
sudo systemctl daemon-reload
sudo systemctl start testweb
```

### 2. Test przed awarią
```bash
systemctl is-active testweb
curl -i --max-time 3 http://127.0.0.1:8080/
```
Oczekiwany wynik: `active`, `HTTP/1.0 200 OK` i treść `testweb OK`. Nie
przechodź dalej, dopóki ten test nie przejdzie.

### 3. Symulacja awarii i diagnoza
Zatrzymaj usługę, zajmij port innym procesem i uruchom usługę:
```bash
sudo systemctl stop testweb
python3 -m http.server 8080 --bind 127.0.0.1 --directory /tmp &
sleep 1
sudo systemctl start testweb
sleep 2
```
Diagnoza:
```bash
systemctl status testweb --no-pager
journalctl -u testweb -n 20 --no-pager
ss -ltnp | grep ':8080'
jobs -l
curl -i --max-time 3 http://127.0.0.1:8080/
```
Oczekiwany wynik: `failed`, w logu `Address already in use`, w `ss` proces
`python3` (jego PID powinien zgadzać się z `jobs -l`). Test `curl` może
zwrócić `200 OK`, ale z listingiem `/tmp` zamiast `testweb OK`. To nie jest
odpowiedź usługi.

### 4. Naprawa i weryfikacja
Zakończ tylko proces, który sam uruchomiłeś, i uruchom usługę:
```bash
kill %1
sleep 1
sudo systemctl reset-failed testweb
sudo systemctl start testweb
```
Jeśli zadanie w tle nie jest dostępne w tej sesji, użyj `kill <PID>` z wyniku `ss`.
Weryfikacja:
```bash
systemctl is-active testweb
ss -ltnp | grep ':8080'
curl -i --max-time 3 http://127.0.0.1:8080/
```
Kryterium naprawy: `active`, jeden proces na porcie (nowy PID usługi) oraz
`HTTP/1.0 200 OK` z treścią `testweb OK`.

Wyniki terminala z każdego etapu są dowodem. Ten playbook opisuje kroki
i oczekiwane wyniki, nie zapis konkretnego wykonania.
