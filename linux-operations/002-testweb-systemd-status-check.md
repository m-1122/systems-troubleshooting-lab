# 002: systemd status check for the testweb service

**Status:** Observed execution in personal lab — read-only status check completed  
**Date:** 2026-12-20  
**Environment:** Ubuntu 24.04.3 LTS VM, reached through SSH  
**Tool:** `linux-triage.sh` with the `--service testweb` option

## Objective

Use the Linux triage helper to inspect the systemd state of the existing `testweb` unit without starting, stopping, enabling, or modifying the service.

## Commands executed

The command was run twice:

```bash
bash ~/linux-triage.sh --service testweb
```

The service-state section was identical in both runs:

```text
=== systemd unit: testweb ===
LoadState=loaded
ActiveState=inactive
SubState=dead
UnitFileState=static
```

Collection timestamps reported by the VM:
- 2026-12-20 16:04:57 UTC
- 2026-12-20 16:05:13 UTC

## Interpretation

| Field | Observed value | Meaning |
|---|---|---|
| `LoadState` | `loaded` | systemd has loaded the unit definition |
| `ActiveState` | `inactive` | The service is not currently active |
| `SubState` | `dead` | No running service process is reported for this unit |
| `UnitFileState` | `static` | The unit is not configured as an enableable unit in the usual way |

The `static` state is not, by itself, a service failure. The earlier [Ticket 004 — Ubuntu web service stopped](../tickets/004-ubuntu-stopped-web-service.md) documents that this lab unit has no `[Install]` section and is started manually with `systemctl start testweb`. That is consistent with the `static` state shown here.

The meaningful operational observation is that the unit definition is loaded but the service is currently stopped. This matches the intentionally stopped state described in Ticket 004.

## Relationship to existing work

This check extends Ticket 004 by using the new helper's optional systemd inspection instead of relying only on a separate `systemctl status` command.

It confirms that the helper can:
- Accept a service name as an argument.
- Read systemd properties for that unit.
- Display the loaded, active, substate, and unit-file state fields.
- Complete without reporting a configuration change.

## Scope and limitations

This run did **not**:
- Start or stop the service.
- Enable the service at boot.
- Read the unit file contents during this command.
- Inspect recent service logs.
- Test the HTTP endpoint with `curl`.
- Check network interfaces, routes, or listening sockets.

No root cause for an application failure is claimed. The output shows a stopped service state, not why the service is stopped.

## Next verification steps

In a separate, explicitly authorized lab exercise, the analyst can:
1. Inspect the unit definition with `systemctl cat testweb`.
2. Read recent logs with `journalctl -u testweb -n 30 --no-pager`.
3. If the goal is to restore the test service, start it with the authorized command `sudo systemctl start testweb`.
4. Check the state again with `systemctl status testweb --no-pager`.
5. Verify the application response using `curl -i --max-time 3 http://127.0.0.1:8080/`.

The steps above are recommendations only; they were not performed in this status-check exercise.

## Result

**Read-only service-state inspection: successful.**

The helper read the `testweb` systemd state consistently on two consecutive runs. The unit was loaded but inactive/dead. No service state or system configuration was changed.
