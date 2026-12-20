# 001: Read-only Ubuntu endpoint triage

**Status:** Observed execution in personal lab — base mode completed successfully  
**Date:** 2026-12-20  
**Collected at:** 2026-12-20 16:02:49 UTC (timestamp reported by the Ubuntu guest)  
**Host label:** Ubuntu-lab  
**OS:** Ubuntu 24.04.3 LTS  
**Kernel:** 6.8.0-151-generic  
**Method:** SSH session from Windows to the Ubuntu VM, followed by local execution of the read-only Bash helper

## Objective

Validate that the Linux triage helper can collect a basic system snapshot from the Ubuntu lab without changing system configuration.

## Command executed

```bash
bash ~/linux-triage.sh
```

The script completed and printed:

`Read-only: yes`

and:

`Collection complete. No system configuration was changed.`

## Evidence collected

### Operating system and uptime

| Check | Observed value |
|---|---|
| Distribution | Ubuntu 24.04.3 LTS |
| Version ID | 24.04 |
| Kernel | 6.8.0-151-generic |
| Uptime | 30 minutes |
| Host label | Ubuntu-lab |

### Filesystem capacity

| Filesystem | Type | Size | Used | Available | Use |
|---|---|---:|---:|---:|---:|
| `/dev/sda2` mounted at `/` | ext4 | 25G | 3.0G | 21G | 13% |

The root filesystem had approximately 21 GB available at the time of collection. The displayed values are rounded by `df -hT`.

### Inode capacity

| Filesystem | Total inodes | Used | Free | Use |
|---|---:|---:|---:|---:|
| `/dev/sda2` mounted at `/` | 1,638,400 | 99,233 | 1,539,167 | 7% |

The inode snapshot did not indicate inode exhaustion. Approximately 93% of the root filesystem's inodes were free at the time of collection.

### CPU process snapshot

The script listed the five highest-CPU processes visible in that sample. The highest displayed value was 0.2% for a kernel worker process; `sshd` and `systemd` were each displayed at 0.1%.

This is a point-in-time process snapshot, not a time-series measurement. It does not rule out short CPU spikes or a problem occurring at another time.

## Initial assessment

- No disk-capacity pressure was visible on the root filesystem.
- No inode-capacity pressure was visible on the root filesystem.
- The sampled CPU usage was low at collection time.
- The operating system and kernel versions were collected successfully.
- The helper reached its completion message and reported that no system configuration was changed.

These observations describe the VM at one point in time. They do not prove that the system has never experienced a resource issue.

## Scope and limitations

The following checks were **not** performed in this run:

- The optional `--service testweb` systemd-unit check.
- The optional `--include-network` interface, route, and listening-socket collection.
- Long-term CPU, memory, disk, or service monitoring.
- A functional application test of the `testweb` service.
- A comparison with an independent monitoring system.

Only the script's default/base mode has been exercised and documented. Optional modes remain unverified.

## Result

**Base-mode validation: successful.**

The script collected the expected OS, uptime, filesystem, inode, and process information and exited after its completion message. No configuration change was reported.

## Next validation steps

1. Run `bash ~/linux-triage.sh --service testweb` and record whether systemd reports the unit as loaded and active.
2. Run `bash ~/linux-triage.sh --include-network` only in the personal lab, then review and redact IP addresses, routes, interface names, and listening ports before sharing output.
3. Compare the service result with `systemctl status testweb` and, if relevant, the application's local health check.
4. Save sanitized terminal evidence if the result is to be published in a public portfolio.

## Privacy and safety

The published report omits process IDs, IP addresses, routes, and raw network details. The commands shown are read-only. No password, token, personal account data, or sensitive network configuration is included.
