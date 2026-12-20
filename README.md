# Systems Troubleshooting Lab

A helpdesk troubleshooting lab covering Ubuntu and Windows incidents. Each ticket documents a symptom, diagnosis, cause, fix, and verification where those details are available. The tickets include both observed incidents and isolated lab exercises.

## Featured

### Inode exhaustion: "No space left on device" with free disk space

Ticket 010 reproduces an inode exhaustion error on a small, isolated ext4 filesystem. The failure occurred while data blocks were still mostly free: `df -h` showed 16M total, 24K used, 15M available, and 1% use. In contrast, `df -i` showed all 208 inodes used, 0 free, and 100% use. Removing the test files restored free inodes and allowed a new file to be created.

[Read ticket 010](tickets/010-ubuntu-no-space-left-inode-exhaustion.md)

## Tickets

| Number | Topic | System | Code or symptom | Link |
|---:|---|---|---|---|
| 001 | Local and remote SSH access to Ubuntu | Ubuntu / Windows | `Connection refused` before the VirtualBox NAT forwarding rule was added | [001](tickets/001-ubuntu-ssh-local-and-remote.md) |
| 002 | Ubuntu file read permissions | Ubuntu | `cat raport.txt`: `Permission denied` | [002](tickets/002-ubuntu-file-permissions.md) |
| 003 | Windows file write permissions | Windows | `labuser` received an access-denied error when writing a file | [003](tickets/003-windows-file-permissions.md) |
| 004 | Stopped `testweb` service | Ubuntu | `curl` connection error (7); service was `inactive (dead)` | [004](tickets/004-ubuntu-stopped-web-service.md) |
| 005 | Incorrect `/etc/hosts` mapping | Ubuntu | `test.local` resolved to `192.0.2.10` instead of `127.0.0.1` | [005](tickets/005-ubuntu-hosts-wrong-ip.md) |
| 006 | Low Windows disk space preventing WSL swap creation | Windows | WSL could not create `swap.vhdx` because the disk lacked space | [006](tickets/006-windows-low-disk-space-wsl-swap.md) |
| 007 | `testweb` port conflict | Ubuntu | `Address already in use` on `127.0.0.1:8080` | [007](tickets/007-ubuntu-web-service-port-conflict.md) |
| 008 | Typo in the `testweb` `ExecStart` path | Ubuntu | systemd status `203/EXEC` | [008](tickets/008-ubuntu-web-service-config-typo.md) |
| 009 | Nonexistent user in the `testweb` `User=` setting | Ubuntu | systemd status `217/USER` | [009](tickets/009-ubuntu-web-service-wrong-user.md) |
| 010 | Inode exhaustion with free data space | Ubuntu | `No space left on device`; `df -i` showed 0 free inodes | [010](tickets/010-ubuntu-no-space-left-inode-exhaustion.md) |
| 011 | One process using a full CPU core | Ubuntu (WSL) | `yes` at 99.9% CPU in `ps`; stopped with `kill` | [011](tickets/011-ubuntu-high-cpu-runaway-process.md) |\n| 012 | Entra ID password reset verified in audit logs | Microsoft Entra ID | Password reset and related audit events | [012](tickets/012-entra-password-reset-audit-log.md) |\n| 013 | Entra ID Helpdesk Administrator role and session revocation | Microsoft Entra ID | Least-privilege role assignment, session revocation, and cleanup | [013](tickets/013-entra-helpdesk-role-and-revoke-sessions.md) |

## Skills demonstrated

- Checking SSH access with OpenSSH, VirtualBox NAT port forwarding, and Tailscale.
- Diagnosing file permissions with `chmod` and Windows ACLs with `icacls`.
- Checking systemd service state and logs with `systemctl` and `journalctl`.
- Identifying listening processes and testing HTTP responses with `ss` and `curl`.
- Diagnosing local name resolution with `getent` and `/etc/hosts`.
- Checking Windows disk usage and comparing file hashes in PowerShell.
- Distinguishing disk-block usage from inode usage with `df -h` and `df -i`.
- Verifying the configured user and executable path for a systemd service.
- Finding a CPU-heavy process with `ps` and `top` and stopping it with `kill`.\n- Reviewing Microsoft Entra ID password-reset and role-management audit events.\n- Applying least-privilege principles to helpdesk roles and documenting session-revocation actions.

## How tickets are structured

The layout varies between tickets. The more detailed service and inode tickets use sections such as Scenario, Symptom and diagnosis, Root cause, Fix and verification, Lessons learned, Prevention, and Limitations. Several tickets also include a Polish troubleshooting playbook (`Troubleshooting playbook (PL)`); not every ticket contains every section.

## Security analysis and human factors\n\nThe repository also contains a separate defensive security portfolio for phishing analysis, social engineering, identity security, and helpdesk incident response. These case studies are kept outside `tickets/` because they document security analysis and human-factor scenarios rather than general troubleshooting tickets.\n\n[Open Security Analysis & Human Factors Lab](security-lab/README.md)\n\n## Lab setup

- Ubuntu-lab is named as the environment in several Ubuntu tickets.
- The `testweb` service is described as a Python HTTP server bound to `127.0.0.1:8080`.
- Ticket 001 describes VirtualBox NAT forwarding from Windows `127.0.0.1:2222` to Ubuntu port 22, and remote access through Tailscale.
- Ticket 010 uses an isolated, loop-mounted ext4 image for the inode exercise.
- Ticket 006 describes launching Ubuntu in WSL on a Windows host.
- Ticket 011 was run in Ubuntu under WSL.
