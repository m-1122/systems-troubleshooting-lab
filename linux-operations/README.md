# Linux Operations Lab

A practical collection of Linux troubleshooting and junior operations exercises. This section links existing, demonstrated work to the everyday responsibilities of a Linux support or junior Linux administrator.

## What is already demonstrated in the repository

| Skill area | Existing evidence | Status |
|---|---|---|
| Remote access | [Ticket 001 — SSH access](../tickets/001-ubuntu-ssh-local-and-remote.md) | Reproduced in lab |
| File ownership and permissions | [Ticket 002 — Ubuntu read permissions](../tickets/002-ubuntu-file-permissions.md) | Reproduced in lab |
| Service availability and logs | [Ticket 004 — stopped web service](../tickets/004-ubuntu-stopped-web-service.md) | Reproduced in lab |
| Name resolution | [Ticket 005 — incorrect hosts mapping](../tickets/005-ubuntu-hosts-wrong-ip.md) | Reproduced in lab |
| Port conflicts | [Ticket 007 — web-service port conflict](../tickets/007-ubuntu-web-service-port-conflict.md) | Reproduced in lab |
| Service execution and identity | [Ticket 008 — incorrect ExecStart](../tickets/008-ubuntu-web-service-config-typo.md), [Ticket 009 — incorrect service user](../tickets/009-ubuntu-web-service-wrong-user.md) | Reproduced in lab |
| Filesystem capacity | [Ticket 010 — inode exhaustion](../tickets/010-ubuntu-no-space-left-inode-exhaustion.md) | Reproduced in lab |
| Process troubleshooting | [Ticket 011 — high CPU process](../tickets/011-ubuntu-high-cpu-runaway-process.md) | Reproduced in lab |
| Read-only endpoint triage | [001 — Read-only Ubuntu endpoint triage](001-read-only-ubuntu-triage.md) | Base mode executed successfully |
| systemd and endpoint inspection | [002 — testweb systemd and endpoint check](002-testweb-systemd-status-check.md) | Diagnosed stopped endpoint; HTTP 200 OK after start; verified stopped again at cleanup |
| Network and listening-socket triage | [003 — Read-only network triage](003-read-only-network-triage.md) | Optional network mode executed successfully; output sanitized |

## Read-only triage helper

[linux-triage.sh](scripts/linux-triage.sh) collects basic local system information: OS and kernel version, uptime, filesystem and inode usage, CPU-heavy processes, and — only when explicitly requested — network configuration and listening TCP sockets. It can optionally inspect one systemd unit.

**Validation status:** the default/base mode has been executed successfully in the author's Ubuntu 24.04.3 LTS VM. The optional `--service` mode was executed twice against `testweb`; the unit was initially inactive and the local endpoint refused a connection, then returned HTTP `200 OK` with body `testweb OK` after the service was started. At the end of the exercise, the service was stopped again; `systemctl is-active` returned `inactive` and the local endpoint once more refused a connection. The optional `--include-network` mode was also executed successfully with `--service testweb`: it collected interface state, routes, and listening TCP sockets and completed without changing system configuration. The public report omits private addresses, gateway values, and exact private routes. See [001 — base-mode results](001-read-only-ubuntu-triage.md), [002 — service and endpoint evidence](002-testweb-systemd-status-check.md), and [003 — sanitized network evidence](003-read-only-network-triage.md). Run the helper only on a personal test machine or an environment where you have permission. Review the script before execution and redact host, process, IP, route, and socket information before sharing output.

Example:

```bash
bash scripts/linux-triage.sh
bash scripts/linux-triage.sh --service testweb
bash scripts/linux-triage.sh --service testweb --include-network
```

The script is read-only. It does not use sudo, install packages, change services, alter configuration, or connect to remote systems. Service start/stop actions in the recorded lab were separate manual commands, not actions performed by the script.

## Next hands-on labs

These are planned exercises, not completed experience:

1. **Backup and restore:** create a test file set, archive it, verify checksums, restore to a separate directory, and document recovery evidence.
2. **Monitoring and alert triage:** define simple CPU, disk, and service-state thresholds; create a synthetic alert; investigate and document the cause.
3. **Nginx:** configure a local test virtual host, inspect access/error logs, and reproduce a safe configuration fault.
4. **Docker:** run a small local container, inspect logs and port mappings, and document restart behavior.
5. **Ansible:** automate a harmless configuration task against disposable local VMs, with an explicit check mode and rollback notes.
6. **MySQL:** create a disposable database, perform a backup, restore it into a separate test database, and verify row counts/checksums.
7. **Git workflow:** document a branch, commit, pull request, review, and rollback workflow.

Do not mark a planned lab as complete until the commands have been run and the results have been captured.

## Case template

Use [CASE-TEMPLATE.md](CASE-TEMPLATE.md) for a new Linux operations case.

## Evidence standard

Every case must distinguish between observed, reproduced, simulated, proposed, and not-tested evidence. See the [Security Lab Methodology](../security-lab/METHODOLOGY.md) for the common quality and privacy standard.
