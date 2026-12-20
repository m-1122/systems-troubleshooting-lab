# 003: Read-only network and listening-socket triage

**Status:** Observed execution in personal lab — network collection completed successfully  
**Date:** 2026-12-20  
**Environment:** Ubuntu 24.04.3 LTS VM  
**Tool:** `linux-triage.sh --service testweb --include-network`

## Objective

Validate the helper's optional network-collection mode and inspect the active state of the `testweb` unit, local interface state, routes, and listening TCP sockets without changing system configuration.

## Command executed

```bash
bash ~/linux-triage.sh --service testweb --include-network
```

The collection completed at **2026-12-20 16:17:52 UTC** and ended with:

```text
Collection complete. No system configuration was changed.
```

The helper marked the collection as read-only.

## Environment and service observations

| Item | Observed value |
|---|---|
| Operating system | Ubuntu 24.04.3 LTS |
| Kernel | 6.8.0-151-generic |
| Uptime | 45 minutes |
| Root filesystem | 25 GB total, 3.0 GB used, 21 GB available (13%) |
| Root filesystem inode use | 7% |
| `testweb` LoadState | `loaded` |
| `testweb` ActiveState | `active` |
| `testweb` SubState | `running` |
| `testweb` UnitFileState | `static` |

This is a later observation than the initial stopped-service check documented in [002 — testweb systemd and endpoint check](002-testweb-systemd-status-check.md). In this run the unit was active and running.

## Network observations (sanitized)

The raw output contained private interface addresses and routes. Those values are intentionally omitted from this public portfolio report.

| Area | Sanitized observation |
|---|---|
| Loopback | Available with IPv4 and IPv6 loopback addresses |
| Primary Ethernet interface | `enp0s3` reported `UP` and had private IPv4 and IPv6 addresses |
| Secondary Ethernet interface | `enp0s8` reported `DOWN` |
| Routing | A default route and connected-subnet route were present; private gateway and network values are withheld |
| Additional route | An additional route via the private gateway was present; exact destination and gateway values are withheld |

The output shows that the VM had an active primary network interface and a configured default route at collection time. It does not by itself prove end-to-end Internet or LAN reachability.

## Listening TCP sockets (sanitized)

The following listening endpoints were visible:

| Local endpoint | Observation |
|---|---|
| `127.0.0.1:53` (local stub resolver) | Listening |
| `127.0.0.54:53` (local stub resolver) | Listening |
| `0.0.0.0:22` | SSH listening on all IPv4 interfaces |
| `[::]:22` | SSH listening on all IPv6 interfaces |
| `127.0.0.1:8080` | Test web service listening on IPv4 loopback only |

The `testweb` listener was bound to `127.0.0.1:8080`, not to all interfaces. This is consistent with the earlier successful local `curl` check, but it does not demonstrate that the web service is reachable from another machine.

The SSH socket bindings show listeners on all local IPv4 and IPv6 interfaces. Socket output alone does not establish whether connections from other devices are allowed through the VM network mode or any firewall.

## Process snapshot

The point-in-time process list showed the collection's `bash` process at 25.0% CPU and `fwupd` at 0.3%. This is a single snapshot taken while the helper was running. It is not evidence of sustained high CPU usage or a confirmed performance issue.

## Validation result and limitations

**Optional `--include-network` collection: executed successfully.**

This run confirms that the helper can:
- Collect interface state and address information.
- Display routing entries.
- List listening TCP sockets.
- Inspect the selected systemd unit.
- Complete and report that no system configuration was changed.

The report deliberately omits private IP addresses, gateway values, exact private routes, and the VM hostname. The raw output should not be published without sanitization.

This exercise did **not**:
- Change network configuration.
- Open or close ports.
- Change firewall rules.
- Test connectivity to external hosts.
- Verify SSH access from another machine.
- Test the web service from outside the VM.

## Result

**Read-only network triage: successful.** The primary interface was up, the secondary interface was down, routing entries were present, and the listening sockets were enumerated. The `testweb` unit was active/running, with its HTTP listener bound to loopback only. No system configuration was changed.
