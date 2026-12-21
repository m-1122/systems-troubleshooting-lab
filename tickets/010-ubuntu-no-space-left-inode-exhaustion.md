# 010: Ubuntu "No space left on device" while the disk has free space (inode exhaustion)

**Status:** Personal lab exercise — reproduced and verified

## Scenario
In Ubuntu-lab, I created a small isolated ext4 filesystem (a 20 MB image file mounted through a loop device at /mnt/lab) with a deliberately small number of inodes (`mkfs.ext4 -N 200`). I then created empty files until the system refused to create more. The test did not touch the system disk or the testweb service.

## Symptom and diagnosis
- `touch: cannot touch 'f198': No space left on device`. The loop stopped after 197 files.
- `df -h /mnt/lab`: Size 16M, Used 24K, Avail 15M, Use% 1%. The data space was almost empty.
- `df -i /mnt/lab`: Inodes 208, IUsed 208, IFree 0, IUse% 100%.
- `ls /mnt/lab | wc -l`: 198 entries.

## Root cause
The filesystem ran out of inodes, not out of data blocks. In ext4 the number of inodes is fixed when the filesystem is created, and every file uses one inode, even an empty one. With 0 free inodes no new file can be created, even though `df -h` shows free space.

## Fix and verification
I removed the files and re-checked the inode usage:

    rm -f /mnt/lab/f*
    df -i /mnt/lab
    touch /mnt/lab/test && echo OK

Results: IUsed back to 11, IFree 197, IUse% 6%, and `touch` printed `OK`. I then unmounted the filesystem and deleted the image:

    cd ~
    sudo umount /mnt/lab
    sudo rm -f /tmp/lab.img

## Evidence
| Stage | `df -h` | `df -i` |
|---|---|---|
| Before | 16M, 1% used | 208 inodes, 11 used, 197 free, 6% |
| Failure | 16M, 1% used | 208 inodes, 208 used, 0 free, 100% |
| After the fix | not repeated | 208 inodes, 11 used, 197 free, 6% |

## Lessons learned
- "No space left on device" does not always mean a full disk. Check blocks (`df -h`) and inodes (`df -i`) separately.
- `df -h` can look healthy while the filesystem is full. Only `df -i` shows 100%.
- The number of inodes in ext4 is fixed at creation, so on a real system the fix is to find and remove the directory with many small files, not to "add" inodes.
- `mkfs.ext4 -N 200` produced 208 inodes, so the requested number is a target, not an exact value.

## Prevention
Monitor inode usage (`df -i`) next to disk space, especially on volumes that hold many small files (logs, temp files, caches). Clean up or rotate such files regularly.

## Limitations
- The test used a small loop-mounted image, not a production volume. The mechanism is the same, but real causes (for example a leaking directory) must be found on the affected system.
- I did not check other causes of the same error (deleted files still held open, quotas) because the diagnosis showed 100% inode usage with free blocks.

## Troubleshooting playbook (PL)

Cel: wywołać błąd „No space left on device” przy wolnym miejscu na dysku, zdiagnozować go przez i-węzły, naprawić i posprzątać.

Wykonuj polecenia w Ubuntu-lab jako zwykły użytkownik, używając sudo tylko tam, gdzie jest podane. Test jest odizolowany w pliku-obrazie i nie dotyka systemu ani usługi testweb.

### 1. Przygotowanie małego systemu plików

    sudo truncate -s 20M /tmp/lab.img
    sudo mkfs.ext4 -q -F -N 200 /tmp/lab.img
    sudo mkdir -p /mnt/lab
    sudo mount -o loop /tmp/lab.img /mnt/lab
    df -h /mnt/lab; df -i /mnt/lab

Oczekiwany wynik: małe użycie bloków (kilka procent) i około 200 i-węzłów, z czego kilka zajętych.

### 2. Wywołanie awarii

    sudo chown marcin:marcin /mnt/lab
    cd /mnt/lab
    for i in $(seq 1 300); do touch f$i || break; done

Oczekiwany wynik: pętla zatrzymuje się z `No space left on device`.

### 3. Diagnoza

    df -h /mnt/lab
    df -i /mnt/lab
    ls /mnt/lab | wc -l

Oczekiwany wynik: `df -h` pokazuje niskie użycie, `df -i` pokazuje `IUse% 100%` i `IFree 0`. Wniosek: skończyły się i-węzły, nie miejsce.

### 4. Naprawa i weryfikacja

    rm -f /mnt/lab/f*
    df -i /mnt/lab
    touch /mnt/lab/test && echo OK

Kryterium naprawy: `IUse%` spada, a `touch` wypisuje `OK`.

### 5. Sprzątanie

    cd ~
    sudo umount /mnt/lab
    sudo rm -f /tmp/lab.img

Wyniki terminala z każdego etapu są dowodem. Ten playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
