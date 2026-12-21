# 004: Ubuntu web service stopped

**Status:** Personal lab exercise — reproduced and verified

## Scenario

In Ubuntu-lab, I configured `testweb` as a systemd service running a Python HTTP server on `127.0.0.1:8080`. Before simulating the outage, I confirmed that the endpoint returned `HTTP/1.0 200 OK` with the response body `testweb OK`. I then intentionally stopped the service.

## Symptom and diagnosis

After I stopped the service, `curl` failed to connect to `127.0.0.1:8080` and returned error (7). The command `systemctl status testweb --no-pager` showed `Active: inactive (dead)`, confirming that the service was stopped.

## Fix and verification

I started the service with `sudo systemctl start testweb` and repeated the same HTTP request:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

The endpoint returned `HTTP/1.0 200 OK` and the expected response body, `testweb OK`. This verified that the endpoint was reachable again from inside the VM. The server binds only to `127.0.0.1`, so the test from the Windows host on port 8080 would not work without a VirtualBox port-forwarding rule.

The unit file has no `[Install]` section and the service was not enabled, so it does not start automatically after a VM reboot. This is a known limitation of the lab setup.

## Troubleshooting playbook (PL)

Cel: sprawdzić, czy lokalny serwer HTTP działa, celowo zatrzymać usługę `testweb`, a następnie przywrócić ją i potwierdzić naprawę tym samym testem.

Wykonuj polecenia w Ubuntu-lab jako zwykły użytkownik, używając `sudo` tylko tam, gdzie jest podane. Jeśli usługa `testweb` jest już skonfigurowana, pomiń przygotowanie i przejdź do sekcji „Test przed awarią”.

### 1. Przygotowanie labu

Utwórz katalog `testweb` w swoim katalogu domowym. Opcja `-p` pozwala wykonać polecenie także wtedy, gdy katalog już istnieje.

```bash
mkdir -p "$HOME/testweb"
```

Zapisz tekst `testweb OK` w pliku `index.html`. Znak `>` nadpisze plik, jeśli już istnieje. Python będzie udostępniał ten plik przez HTTP; nie generuje jego treści.

```bash
printf 'testweb OK\n' > "$HOME/testweb/index.html"
```

Utwórz plik usługi `testweb.service`. `sudo tee` zapisuje konfigurację w katalogu systemowym, a `>/dev/null` ukrywa jej kopię w terminalu. Powłoka podstawia nazwę użytkownika za `$USER` i ścieżkę katalogu domowego za `$HOME`. `ExecStart` uruchamia serwer Pythona na porcie 8080, tylko pod lokalnym adresem `127.0.0.1`.

```bash
sudo tee /etc/systemd/system/testweb.service >/dev/null <<EOF
[Service]
User=$USER
ExecStart=/usr/bin/python3 -m http.server 8080 --bind 127.0.0.1 --directory "$HOME/testweb"
EOF
```

Wczytaj konfigurację usług ponownie i uruchom `testweb`.

```bash
sudo systemctl daemon-reload
sudo systemctl start testweb
```

`daemon-reload` każe systemd ponownie odczytać pliki usług. `start` uruchamia usługę.

### 2. Test przed awarią

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

`-i` pokazuje nagłówki HTTP razem z treścią odpowiedzi. `--max-time 3` ogranicza czas testu do trzech sekund.

Oczekiwany wynik: `HTTP/1.0 200 OK` i treść `testweb OK`. Bez `-i` zobaczysz samą treść `testweb OK` — to też normalne.

Jeśli `curl` nie może się połączyć, nie przechodź jeszcze do symulacji. Sprawdź stan usługi:

```bash
systemctl status testweb --no-pager
```

`--no-pager` wypisuje wynik bezpośrednio w terminalu. Sam status `active (running)` nie zastępuje udanego testu HTTP. Przejdź dalej dopiero wtedy, gdy `curl` pokaże `200 OK` i `testweb OK`.

### 3. Symulacja awarii i diagnoza

Celowo zatrzymaj usługę testową. To jest krok, który wywołuje awarię:

```bash
sudo systemctl stop testweb
```

Powtórz ten sam test HTTP:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Oczekiwany wynik: `curl` nie może nawiązać połączenia i zwraca błąd (7). To błąd połączenia, nie kod HTTP — serwer nie zwrócił żadnej odpowiedzi.

Sprawdź, czy usługa faktycznie jest zatrzymana:

```bash
systemctl status testweb --no-pager
```

Oczekiwany wynik: `Active: inactive (dead)`.

### 4. Naprawa i weryfikacja

Uruchom zatrzymaną usługę:

```bash
sudo systemctl start testweb
```

Powtórz dokładnie ten sam test co przed awarią:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Kryterium naprawy: wraca `HTTP/1.0 200 OK` i treść `testweb OK`. Potwierdza to, że serwer jest znów dostępny z wnętrza VM.

Wyniki terminala z testów przed zatrzymaniem, po zatrzymaniu i po ponownym uruchomieniu są dowodem. Ten playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
