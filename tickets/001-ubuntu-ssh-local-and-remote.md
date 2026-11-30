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

To jest plan weryfikacji. Dotychczasowa próba przez NAT zwróciła
`Connection refused`. Nie zapisano udanego ponownego testu.
Tailscale nie był testowany.

### Dostęp lokalny: Windows PowerShell → Ubuntu przez VirtualBox NAT

Przed testem uruchom `Ubuntu-lab` i sprawdź w VirtualBox regułę:
TCP `127.0.0.1:2222` na hoście → port `22` w Ubuntu.

1. W PowerShellu na Windowsie spróbuj zalogować się przez SSH.
   Zamiast `USER` wpisz nazwę konta w Ubuntu.

   ```powershell
   ssh -p 2222 USER@127.0.0.1
   ```

2. Tylko po udanym logowaniu sprawdź w sesji SSH, czy trafiłeś
   do oczekiwanej maszyny (`Ubuntu-lab`).

   ```bash
   hostname
   ```

Jeśli pojawi się `Connection refused`, zapisz komunikat, sprawdź regułę NAT
i działanie OpenSSH Server w Ubuntu, a potem ponów krok 1.
Do czasu udanego logowania i potwierdzenia nazwy maszyny zostaw
`Pending verification`.

### Dostęp zdalny: drugi komputer → Ubuntu przez Tailscale

Ten test jest na później. Najpierw oba urządzenia muszą być w tej samej
prywatnej sieci Tailscale. Test rozpocznij z drugiego komputera
podłączonego do innej sieci.

1. Połącz się przez SSH z adresem Tailscale maszyny Ubuntu.
   Podstaw nazwę konta za `USER` i adres maszyny za `TAILSCALE_IP`.

   ```bash
   ssh -p 22 USER@TAILSCALE_IP
   ```

2. Tylko po udanym logowaniu sprawdź w sesji SSH, czy wynik
   odpowiada oczekiwanej maszynie (`Ubuntu-lab`).

   ```bash
   hostname
   ```

Zostaw `Planned — not tested`, dopóki test nie zostanie wykonany.
Po teście zapisz rzeczywisty wynik w części angielskiej.
