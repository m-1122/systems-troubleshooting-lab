# 006: Low disk space on Windows prevented WSL swap creation

**Status:** Resolved — verified

## Scenario

While preparing a firewall lab, I tried to launch Ubuntu in WSL on my Windows host. WSL reported that it could not create its swap file. This was a real incident on my own Windows host, not a simulated lab exercise.

## Symptom and diagnosis

WSL reported that it could not create `swap.vhdx` on `C:` because there was not enough space on the disk. PowerShell also reported that PSReadLine could not write to `ConsoleHost_history.txt` for the same reason. Both errors pointed to insufficient free space on the Windows host, not to an issue with the Ubuntu filesystem or the firewall.

The initial Disk Cleanup selection showed only 7.06 MB of potential savings. I used PowerShell to list the largest files in my Windows user profile and found two copies of `ubuntu-24.04.3-live-server-amd64.iso`, each 3.08 GiB. Comparing their SHA-256 hashes returned `True`, confirming that the two files had identical contents.

## Root cause

The `C:` drive did not have enough free space for WSL to create `swap.vhdx`. Two identical copies of the same 3.08 GiB ISO were among the largest files in the user profile.

## Fix and verification

I identified one copy of the Ubuntu ISO as the cleanup candidate and kept the other as installation media. Virtual machine disks and the WSL distribution disk were excluded from cleanup.

Removing one copy was expected to free approximately 3.08 GiB. That was the size of the duplicate, not a measured increase in free space or proof that this file alone filled the drive.

After removing the duplicate ISO, I closed all WSL sessions with `wsl --shutdown` and started Ubuntu again. WSL reached an interactive prompt without the swap.vhdx error, and `whoami` returned my username. This verified that the repair worked. A later check with `Get-PSDrive C` showed 3.05 GB free, so space remains tight on this drive.

## Lessons learned

- A full disk can break several unrelated tools at once. Here, WSL and PowerShell history failed for the same reason.
- Disk Cleanup showed only 7.06 MB of savings. Listing the largest files and comparing hashes found a safe candidate that the built-in tool missed.
- Confirm a duplicate by hash before deleting anything. The size of a file alone is not proof that it is a copy.
- The proof of the repair is a fresh WSL start without the error, not the amount of free space.

## Prevention

Check free space on `C:` (`Get-PSDrive C`) before starting large tasks, and avoid keeping duplicate installation media. Keep virtual machine disks and the WSL distribution disk out of any cleanup.

## Limitations

- Free space before the fix was not recorded; after the fix `Get-PSDrive C` showed 3.05 GB free. The 3.08 GiB figure is the expected size of the removed copy, not a measured increase.
- Free space on this drive remains low, so the same error can return if the disk fills up again.

## Troubleshooting playbook (PL)

Cel: sprawdzić, czy brak miejsca na dysku Windows uniemożliwia utworzenie pliku `swap.vhdx`, znaleźć bezpieczny sposób na odzyskanie miejsca i potwierdzić naprawę przez ponowne uruchomienie Ubuntu w WSL.

Wykonuj polecenia w PowerShellu na głównym Windowsie, nie w Ubuntu ani w `Windows-lab`. Nie zapełniaj celowo dysku systemowego, żeby odtworzyć tę awarię.

### 1. Sprawdź objaw i wolne miejsce

Zachowaj komunikat błędu WSL, a potem sprawdź wolne miejsce na dysku, którego dotyczy błąd:

```powershell
Get-PSDrive C
```

Zapisz wartość z kolumny `Free (GB)`, jeśli możesz ją odczytać przed czyszczeniem. Błąd zapisu historii PowerShella jest dodatkowym objawem braku miejsca, ale testem naprawy będzie ponowny start WSL.

### 2. Znajdź duże pliki

```powershell
Get-ChildItem -LiteralPath $env:USERPROFILE -File -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.Length -ge 200MB -and $_.FullName -like 'C:\*' } |
    Sort-Object Length -Descending |
    Select-Object -First 20 |
    Format-Table @{N='GiB'; E={[math]::Round($_.Length / 1GB, 2)}}, FullName -Wrap
```

Polecenie przegląda profil użytkownika i pokazuje do 20 największych znalezionych plików na `C:` o rozmiarze co najmniej 200 MiB. Niczego nie usuwa. Duży plik nie musi być zbędny: nie traktuj plików `.vdi` ani `ext4.vhdx` jako kandydatów do usunięcia tylko ze względu na rozmiar.

### 3. Potwierdź duplikat przed usunięciem

Podstaw rzeczywiste ścieżki do dwóch podejrzanych kopii. W tym przypadku jedna leżała na Pulpicie, a druga w jego podfolderze:

```powershell
$a = "$env:USERPROFILE\Desktop\ubuntu-24.04.3-live-server-amd64.iso"
$b = "$env:USERPROFILE\Desktop\<podfolder>\ubuntu-24.04.3-live-server-amd64.iso"

$h1 = (Get-FileHash -LiteralPath $a -Algorithm SHA256 -ErrorAction Stop).Hash
$h2 = (Get-FileHash -LiteralPath $b -Algorithm SHA256 -ErrorAction Stop).Hash
"Identical copies: $($h1 -eq $h2)"
```

Wynik `True`, po poprawnym odczycie obu plików, potwierdza identyczną zawartość. Jeśli pojawi się błąd lub wynik `False`, nie usuwaj żadnej kopii na podstawie tego testu.

Sprawdź w VirtualBoxie, czy któreś ISO jest podpięte do napędu optycznego VM. Zachowaj podpiętą kopię. Jeśli żadna nie jest podpięta i zbędna jest kopia wskazana przez `$b`, usuń tylko ją:

```powershell
Remove-Item -LiteralPath $b -Confirm
```

`-Confirm` prosi o potwierdzenie. Sprawdź ścieżkę przed zaakceptowaniem: polecenie usuwa plik bez przenoszenia do Kosza.

### 4. Powtórz test WSL

Ponownie sprawdź wolne miejsce:

```powershell
Get-PSDrive C
```

Jeśli WSL nadal działa, zapisz w nim pracę i zamknij wszystkie jego sesje z PowerShella:

```powershell
wsl --shutdown
```

Otwórz Ubuntu tak samo jak przed awarią. Gdy pojawi się prompt, wpisz w Ubuntu:

```bash
whoami
```

Kryterium naprawy: świeży start nie zgłasza błędu `swap.vhdx`, a `whoami` zwraca nazwę użytkownika. Sam wzrost wolnego miejsca potwierdza odzyskanie miejsca, nie naprawę WSL.

Komunikat błędu, wynik porównania hashy, odczyt wolnego miejsca i wynik ponownego startu to dowody. Playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
