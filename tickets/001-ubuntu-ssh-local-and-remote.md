# 001: Ubuntu VM SSH Access

## Local access: Windows PowerShell to Ubuntu via VirtualBox NAT

Status: Pending verification

OpenSSH Server was installed in the Ubuntu VM. Before the NAT port
forwarding change, `ssh -p 2222 USER@127.0.0.1` returned
`Connection refused`.

The forwarding rule to verify maps TCP `127.0.0.1:2222` on the Windows
host to port `22` in the Ubuntu guest.

To verify local access, run `ssh -p 2222 USER@127.0.0.1` from Windows
PowerShell. Replace `USER` with the Ubuntu username. After logging in,
run `hostname` and check that it identifies the expected VM.

No successful retest has been recorded.

## Remote access: second computer to Ubuntu via Tailscale

Status: Planned — not tested

The plan is to connect the Ubuntu VM and a second computer to the same
private Tailscale network. From the second computer on a different
network, connect to the VM's Tailscale address on port `22`. After
logging in, run `hostname` to confirm that the session is on the
expected VM.

This plan does not require a public IP address for the VM or port
forwarding on the router. Tailscale has not been deployed or tested
in this lab.

## Troubleshooting playbook (PL)

### Dostęp lokalny: Windows PowerShell → Ubuntu przez VirtualBox NAT

Przed testem uruchom `Ubuntu-lab`. W ustawieniach sieci VM w VirtualBox
sprawdź regułę przekierowania: TCP, adres hosta `127.0.0.1`, port hosta
`2222`, port gościa `22`.

1. W PowerShellu na Windowsie spróbuj zalogować się przez SSH.
   Zamiast `USER` wpisz nazwę swojego konta w Ubuntu.

   ```powershell
   ssh -p 2222 USER@127.0.0.1
   ```

2. Tylko jeśli logowanie się powiedzie, wykonaj tę komendę w otwartej
   sesji SSH. Oczekiwany wynik: `Ubuntu-lab`.

   ```bash
   hostname
   ```

Jeśli pojawi się `Connection refused`, zapisz komunikat, sprawdź regułę
NAT i upewnij się, że OpenSSH Server działa w Ubuntu. Potem ponów krok 1.
Zostaw `Pending verification` do czasu udanego logowania i potwierdzenia
nazwy VM.

### Dostęp zdalny: drugi komputer → Ubuntu przez Tailscale

Wykonaj ten test dopiero po skonfigurowaniu Tailscale na obu urządzeniach.
Sprawdź, czy należą do tej samej prywatnej sieci Tailscale. Test rozpocznij
z drugiego komputera podłączonego do innej sieci.

1. Połącz się z adresem Tailscale VM na porcie `22`. Zastąp `USER`
   nazwą konta w Ubuntu, a `TAILSCALE_IP` adresem Tailscale VM.
   Nie używaj tu `127.0.0.1:2222` — to adres z osobnego testu NAT.

   ```bash
   ssh -p 22 USER@TAILSCALE_IP
   ```

2. Tylko jeśli logowanie się powiedzie, wykonaj tę komendę w sesji SSH.
   Oczekiwany wynik: `Ubuntu-lab`.

   ```bash
   hostname
   ```

Zapisz faktyczny wynik w angielskiej części ticketu. Do czasu wykonania
testu zostaw `Planned — not tested`.
