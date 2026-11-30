# 004: Ubuntu web service stopped

Status: Resolved — verified

## Scenario

In `Ubuntu-lab`, I configured `testweb` as a systemd service running
a Python HTTP server on `127.0.0.1:8080`. Before simulating the outage,
I confirmed that the endpoint returned `HTTP/1.0 200 OK` with the
response body `testweb OK`. I then intentionally stopped the service.

## Symptom and diagnosis

After I stopped the service, `curl` failed to connect to
`127.0.0.1:8080` and returned error `(7)`. The command
`systemctl status testweb --no-pager` showed `Active: inactive (dead)`,
confirming that the service was stopped.

## Fix and verification

I started the service with `sudo systemctl start testweb` and repeated
the same HTTP request:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

The endpoint returned `HTTP/1.0 200 OK` and the expected response body,
`testweb OK`. This verified that the endpoint was reachable again from
inside the VM.

## Troubleshooting playbook (PL)

Poniżej są kroki wykonane w `Ubuntu-lab`: od przygotowania usługi po
sprawdzenie, czy naprawa przywróciła działanie strony.

### Przygotowanie labu

1. Utworzyłem katalog `testweb` w swoim katalogu domowym. Opcja `-p`
   sprawia, że polecenie nie zgłasza błędu, jeśli katalog już istnieje.

   ```bash
   mkdir -p ~/testweb
   ```

2. Zapisałem tekst `testweb OK` w pliku `index.html`. Znak `>` kieruje
   wynik do pliku i nadpisuje jego poprzednią zawartość, jeśli już istniał.

   ```bash
   printf 'testweb OK\n' > ~/testweb/index.html
   ```

3. Utworzyłem plik usługi `testweb.service`. `sudo tee` zapisuje konfigurację
   w katalogu systemowym. Powłoka podstawia nazwę mojego konta za `$USER`
   i ścieżkę do katalogu domowego za `$HOME`. `ExecStart` uruchamia serwer
   Pythona, który udostępnia katalog `testweb` na porcie `8080`, tylko pod
   lokalnym adresem `127.0.0.1`.

   ```bash
   sudo tee /etc/systemd/system/testweb.service >/dev/null <<EOF
   [Service]
   User=$USER
   ExecStart=/usr/bin/python3 -m http.server 8080 --bind 127.0.0.1 --directory $HOME/testweb
   EOF
   ```

4. Poleciłem `systemd` ponownie wczytać konfigurację usług, żeby uwzględnił
   nowy plik `testweb.service`.

   ```bash
   sudo systemctl daemon-reload
   ```

5. Uruchomiłem usługę testową.

   ```bash
   sudo systemctl start testweb
   ```

6. Wykonałem pierwszą próbę połączenia. Opcja `--max-time 3` ogranicza
   czas wykonania polecenia do trzech sekund. Próba zwróciła błąd połączenia
   `(7)`. Przyczyna tego pierwszego błędu nie została ustalona.

   ```bash
   curl --max-time 3 http://127.0.0.1:8080/
   ```

7. Sprawdziłem stan usługi. Wynik: `Active: active (running)`.
   Opcja `--no-pager` wypisuje wynik bezpośrednio w terminalu.

   ```bash
   systemctl status testweb --no-pager
   ```

### Symulacja awarii, diagnoza i naprawa

1. Sprawdziłem działanie strony przed wywołaniem awarii. Opcja `-i`
   pokazuje nagłówki HTTP razem z treścią odpowiedzi. Wynik:
   `HTTP/1.0 200 OK` i treść `testweb OK`.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```

2. Celowo zatrzymałem usługę testową, żeby zasymulować awarię.

   ```bash
   sudo systemctl stop testweb
   ```

3. Powtórzyłem ten sam test. `curl` zwrócił błąd `(7)`: nie udało się
   połączyć z portem `8080`, więc nie otrzymałem odpowiedzi HTTP.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```

4. Sprawdziłem stan usługi. Wynik `Active: inactive (dead)` potwierdził,
   że usługa była zatrzymana.

   ```bash
   systemctl status testweb --no-pager
   ```

5. Uruchomiłem zatrzymaną usługę.

   ```bash
   sudo systemctl start testweb
   ```

6. Powtórzyłem ten sam test HTTP. Wróciło `HTTP/1.0 200 OK` i `testweb OK`,
   co potwierdziło, że strona znów była dostępna z wnętrza VM.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```
