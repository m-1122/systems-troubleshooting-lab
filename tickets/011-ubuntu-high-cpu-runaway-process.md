# 011: Ubuntu runs slowly because one process uses a full CPU core

**Status:** Personal lab exercise — reproduced and verified

## Scenario

In Ubuntu running under WSL (16 logical CPUs according to `nproc`), I simulated the typical "my computer got slow" report. I started a process that does no useful work but uses 100% of one CPU core (`yes > /dev/null &`), then found it with standard tools and stopped it. The test did not touch any service or file.

## Symptom and diagnosis

- `ps aux --sort=-%cpu | head -4`: PID 587 (`yes`) at 99.9% CPU, state `R` (running), 0:52 of CPU time.
- `top -bn1 | head -12`: the same process at 100.0% CPU. The CPU line showed 89.6% idle, because only one of 16 logical CPUs was busy.
- `top` memory line: 7750.7 MiB free of 9845.7 MiB, swap unused (3072 MiB free). Memory was not the cause.
- `uptime`: load average 0.66, 0.22, 0.08 about 50 seconds after the start. It rose slowly, because it is an average over 1, 5 and 15 minutes.

## Root cause

One runaway process (`yes`, PID 587) ran in an endless loop and used a full CPU core. The rest of the system was idle, so the slowdown had a single identifiable culprit.

## Fix and verification

I stopped the process with its PID:

```bash
kill 587
sleep 2
ps -C yes
uptime
```

My first attempt was `kill <PID>`, which failed with `syntax error near unexpected token 'newline'`. I typed the placeholder literally, and bash treats `<` as a redirect. During that time the process kept running (1:42 of CPU time). The correct command used the real PID.

Results: the shell printed `Terminated`, so a plain `kill` (SIGTERM) was enough and `kill -9` was not needed. `ps -C yes` returned only the header line, so no `yes` process remained. `uptime` right after showed load average 0.90, 0.39, 0.15. The 1-minute value was still higher than during the fault, because the average lags. I did not wait to observe it falling.

## Evidence

| Stage | uptime (load average 1/5/15 min) | Top process by CPU |
|---|---|---|
| Before | 0.15, 0.05, 0.02 | `/sbin/init`, 0.9% |
| Failure | 0.66, 0.22, 0.08 | `yes` (PID 587), 99.9% |
| After the fix | 0.90, 0.39, 0.15 | no `yes` process |

## Lessons learned

- "The computer is slow" needs a measurement first. `ps aux --sort=-%cpu` and `top` show which process uses the CPU and its PID.
- Load average is a delayed signal. The per-process CPU figure is the direct evidence.
- On a machine with 16 logical CPUs, one busy process leaves most of the CPU idle (89.6% idle here), yet that process is still at 100% of its core.
- `kill PID` asks the process to exit. `kill -9` is for processes that ignore it.
- Replace placeholders like `<PID>` with the real value before running a command.

## Prevention

Keep a habit of checking the top CPU consumers before restarting anything. On real systems, find out why the process loops (a bug, a stuck job, a missing limit) instead of only killing it, and consider monitoring CPU and load.

## Limitations

The test used a synthetic process in WSL, not a production server. The mechanism is the same, but a real runaway process needs its cause found on the affected system. I did not measure disk space or other possible causes, because the diagnosis showed one process at 100% CPU with free memory.

## Troubleshooting playbook (PL)

Cel: wywołać zgłoszenie „komputer jest wolny” przez proces zajmujący cały rdzeń CPU, zdiagnozować je, naprawić i zweryfikować.

Wykonuj polecenia w Ubuntu jako zwykły użytkownik, bez sudo. Test nie dotyka żadnej usługi ani pliku.

### 1. Stan wyjściowy

```bash
nproc
uptime
ps aux --sort=-%cpu | head -4
```

Oczekiwany wynik: liczba rdzeni, niski load average i brak procesu zajmującego CPU.

### 2. Wywołanie awarii

```bash
yes > /dev/null &
echo "PID: $!"
sleep 20
```

Oczekiwany wynik: wypisany PID procesu `yes`.

### 3. Diagnoza

```bash
uptime
ps aux --sort=-%cpu | head -4
top -bn1 | head -12
```

Oczekiwany wynik: `yes` na pierwszym miejscu z około 100% CPU, a load average rośnie powoli. Wniosek: winny jest jeden konkretny proces.

### 4. Naprawa i weryfikacja

```bash
kill "$(pgrep -x yes)"
sleep 2
ps -C yes
uptime
```

Kryterium naprawy: `ps -C yes` nie pokazuje procesu, a w terminalu pojawia się `Terminated`. Load average nie musi od razu spaść, bo jest średnią z 1, 5 i 15 minut.

### 5. Sprzątanie

Nie jest potrzebne. Proces został zakończony, a test nie utworzył żadnych plików.

Wyniki terminala z każdego etapu są dowodem. Ten playbook opisuje kroki i oczekiwane wyniki, nie zapis konkretnego wykonania.
