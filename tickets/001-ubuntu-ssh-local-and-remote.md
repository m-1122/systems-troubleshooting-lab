# 001: Ubuntu VM SSH Access

## Local access: Windows PowerShell to Ubuntu via VirtualBox NAT

**Status:** Personal lab exercise — reproduced and verified

### Scenario

OpenSSH Server was installed in the Ubuntu VM. Before the NAT port-forwarding change, an SSH attempt to `127.0.0.1:2222` returned `Connection refused`.

The forwarding rule maps TCP `127.0.0.1:2222` on the Windows host to TCP port 22 in the Ubuntu guest.

### Fix and verification

After the forwarding rule was added, `ssh -p 2222 USER@127.0.0.1` from Windows PowerShell logged in to the Ubuntu VM. The `hostname` returned inside the SSH session matched the hostname checked directly in the VM console.

## Remote access: Windows laptop to Ubuntu via Tailscale

**Status:** Personal lab exercise — reproduced and verified

### Scenario

The Ubuntu VM and a second Windows computer were connected to the same private Tailscale network (tailnet). From a different network, such as an authorized office guest network or a mobile hotspot, the Windows SSH client connected to the Ubuntu VM's Tailscale IP on TCP port 22.

This used the existing OpenSSH Server, not the separate Tailscale SSH feature. No public IP address or router port forwarding was required.

### Fix and verification

Tailscale was installed inside the Ubuntu VM and the machine was joined to the tailnet with `sudo tailscale up`. The VM's Tailscale IPv4 address was read with `tailscale ip -4`.

From the second Windows computer on a different network, `Test-NetConnection -ComputerName TAILSCALE_IP -Port 22` returned `TcpTestSucceeded: True`. `ssh -p 22 USER@TAILSCALE_IP` logged in to the Ubuntu VM, and `hostname` matched the value checked in the VM console.

## Troubleshooting playbook (PL)

### A. Dostęp lokalny: Windows → Ubuntu przez VirtualBox NAT

1. Sprawdź regułę w VirtualBox

Uruchom Ubuntu-lab. Reguła ma kierować TCP z `127.0.0.1:2222` na hoście Windows na port 22 w Ubuntu.

2. Połącz się z hosta Windows

W PowerShellu wpisz poniższą komendę. Podmień `USER` na nazwę użytkownika w Ubuntu.

```powershell
ssh -p 2222 USER@127.0.0.1
```

3. Potwierdź, do której maszyny trafiłeś

Wykonaj tę komendę dopiero po udanym logowaniu, w sesji SSH. Wynik porównaj z nazwą hosta Ubuntu odczytaną bezpośrednio w VM.

```bash
hostname
```

Jeśli pojawi się `Connection refused`, zapisz komunikat, sprawdź regułę NAT i stan usługi `ssh` w Ubuntu (sekcja B, krok 2). Zostaw `Verification pending`, dopóki logowanie i sprawdzenie nazwy hosta nie przejdą.

### B. Dostęp zdalny: inna sieć → Ubuntu przez Tailscale

1. Zainstaluj Tailscale wewnątrz Ubuntu

Zrób to w terminalu Ubuntu-lab, nie na hoście Windows. Polecenie pobiera i uruchamia oficjalny instalator Tailscale.

```bash
curl -fsSL https://tailscale.com/install.sh | sh
```

2. Sprawdź usługę OpenSSH w Ubuntu

Oczekiwany stan to `active`. Jeśli usługa nie działa, nie przechodź jeszcze do testu z drugiego komputera.

```bash
systemctl is-active ssh
```

3. Dołącz Ubuntu do prywatnej sieci Tailscale

Jeśli polecenie wyświetli link logowania, otwórz go w przeglądarce i zaloguj się. Nie dodawaj `--ssh` — w tym labie używamy OpenSSH.

```bash
sudo tailscale up
```

4. Odczytaj adres Tailscale maszyny Ubuntu

Zapisz wynik do własnego testu. To adres VM w prywatnej sieci Tailscale, nie publiczny adres routera.

```bash
tailscale ip -4
```

5. Przygotuj drugi komputer z Windows

Zainstaluj klienta z oficjalnej strony Tailscale (https://tailscale.com/download) i zaloguj go do tej samej sieci Tailscale co Ubuntu. Zostaw VM uruchomioną i podłączoną do internetu.

Podłącz drugi komputer do innej sieci, np. gościnnego Wi‑Fi w drugim biurze, jeśli regulamin na to pozwala, albo do hotspotu telefonu. Jeśli Wi‑Fi wymaga zaakceptowania regulaminu w przeglądarce, zrób to przed testem. Nie obchodź blokad sieci firmowej.

6. Sprawdź dostępność portu 22 z drugiego komputera

W PowerShellu podmień `TAILSCALE_IP` na adres z kroku 4. `TcpTestSucceeded: True` oznacza, że port odpowiada — nie oznacza jeszcze udanego logowania.

```powershell
Test-NetConnection -ComputerName TAILSCALE_IP -Port 22
```

7. Zaloguj się przez SSH

`USER` to konto w Ubuntu, nie login do Tailscale. Użyj portu 22, nie 2222: łączysz się z adresem Tailscale VM, a nie z lokalnym przekierowaniem VirtualBox. Przy pierwszym połączeniu potwierdź klucz hosta tylko po sprawdzeniu jego odcisku.

```powershell
ssh -p 22 USER@TAILSCALE_IP
```

8. Potwierdź nazwę hosta

Po udanym logowaniu uruchom tę komendę w sesji SSH i porównaj wynik z nazwą hosta Ubuntu sprawdzoną w konsoli VM.

```bash
hostname
```

9. Jeśli połączenie nie działa, zapisz dokładny wynik

- `TcpTestSucceeded: False` — sprawdź, czy VM działa, oba urządzenia są w tym samym tailnecie, a reguły Tailscale i zapory Ubuntu pozwalają na TCP 22. Nie otwieraj portu na routerze. Jeśli sieć biura blokuje Tailscale, przetestuj połączenie z dozwolonej sieci, np. własnego hotspotu.
- `Permission denied` po uruchomieniu `ssh` — połączenie dotarło do serwera SSH. Sprawdź nazwę konta Ubuntu oraz metodę logowania (hasło lub klucz).
- Udane logowanie i poprawny `hostname` — zapisz datę, rodzaj sieci (np. hotspot) i faktyczny wynik w angielskiej części ticketu. Udany test przez hotspot nie potwierdza jeszcze działania z sieci biurowej.

Nie zmieniaj statusu na `Resolved — verified`, dopóki nie zalogujesz się z innej sieci i nie potwierdzisz nazwy hosta. Samo wklejenie instrukcji do GitHuba nie jest testem.
