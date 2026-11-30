# 004: Ubuntu web service stopped

Status: Resolved — verified

## Scenario

In `Ubuntu-lab`, I confirmed that the local `testweb` service returned
`HTTP/1.0 200 OK` and `testweb OK`. I then intentionally stopped the
service to simulate an outage.

## Symptom and diagnosis

After the service was stopped, `curl` could not connect to
`127.0.0.1:8080` and returned error `(7)`. The command
`systemctl status testweb --no-pager` showed `Active: inactive (dead)`,
confirming that the service was stopped.

## Fix and verification

I started the service with `sudo systemctl start testweb` and repeated
the same HTTP request:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

The server returned `HTTP/1.0 200 OK` and the expected response body,
`testweb OK`. This confirmed that the page was reachable again from
inside the VM.

## Troubleshooting playbook (PL)

Poniżej są kroki wykonane w `Ubuntu-lab`. Każdy numer to jedna komenda.

1. Sprawdziłem działanie strony przed wywołaniem awarii.
   Wynik: `HTTP/1.0 200 OK` i treść `testweb OK`.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```

2. Celowo zatrzymałem usługę testową.

   ```bash
   sudo systemctl stop testweb
   ```

3. Powtórzyłem ten sam test HTTP. `curl` zwrócił błąd `(7)`:
   nie udało się połączyć z portem `8080`. Serwer nie zwrócił kodu HTTP.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```

4. Sprawdziłem stan usługi. Wynik `Active: inactive (dead)`
   potwierdził, że usługa była zatrzymana.

   ```bash
   systemctl status testweb --no-pager
   ```

5. Uruchomiłem usługę ponownie.

   ```bash
   sudo systemctl start testweb
   ```

6. Powtórzyłem ten sam test HTTP. Wróciło `HTTP/1.0 200 OK`
   i `testweb OK`, co potwierdziło przywrócenie działania strony.

   ```bash
   curl -i --max-time 3 http://127.0.0.1:8080/
   ```
