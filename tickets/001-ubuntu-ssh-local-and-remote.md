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

1. Uruchom `Ubuntu-lab`. W ustawieniach sieci VM w VirtualBox sprawdź
   regułę przekierowania: TCP, adres hosta `127.0.0.1`, port hosta
   `2222`, port gościa `22`.
2. Otwórz PowerShell na Windowsie, nie terminal w Ubuntu. Wykonaj:

   ```powershell
   ssh -p 2222 USER@127.0.0.1
   ```

   Zamiast `USER` wpisz nazwę konta w Ubuntu. Port `2222` to port
   po stronie Windowsa, który przekierowujesz do portu `22` w VM.
3. Po zalogowaniu wpisz `hostname` w sesji SSH. Porównaj wynik
   z nazwą VM (`Ubuntu-lab`), żeby potwierdzić, że trafiłeś
   do właściwego systemu.
4. Jeśli logowanie się nie uda, zapisz dokładny komunikat. Przy
   `Connection refused` sprawdź ponownie regułę NAT i upewnij się,
   że OpenSSH Server działa w Ubuntu. Potem powtórz ten sam test
   z PowerShella.
5. Zmień status w angielskiej części na `Verified` dopiero po
   udanym logowaniu i potwierdzeniu nazwy VM.

### Dostęp zdalny: drugi komputer → Ubuntu przez Tailscale

1. Po skonfigurowaniu Tailscale sprawdź, czy Ubuntu VM i drugi
   komputer należą do tej samej prywatnej sieci Tailscale.
2. Z drugiego komputera, podłączonego do innej sieci, połącz się
   przez SSH z adresem Tailscale VM na porcie `22`. W tym teście
   nie używaj `127.0.0.1:2222` — to adres z osobnego testu NAT.
3. Po zalogowaniu wykonaj `hostname` i porównaj wynik z nazwą VM.
   Zapisz wynik testu w angielskiej części. Do czasu wykonania
   testu zostaw status `Planned — not tested`.
