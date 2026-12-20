# 002: systemd status and endpoint check for the testweb service

**Status:** Observed execution in personal lab — read-only service-state and endpoint checks completed  
**Date:** 2026-12-20  
**Environment:** Ubuntu 24.04.3 LTS VM, reached through SSH  
**Tools:** `linux-triage.sh` with `--service testweb`; `curl`

## Objective

Inspect the systemd state of the existing `testweb` unit and check whether its local HTTP endpoint accepts a connection, without starting, stopping, enabling, or modifying the service.

## Commands executed

The service-state command was run twice:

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

The local endpoint was then checked while the unit was still inactive:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Observed output:

```text
curl: (7) Failed to connect to 127.0.0.1 port 8080 after 0 ms: Couldn't connect to server
```

## Interpretation

| Field | Observed value | Meaning |
|---|---|---|
| `LoadState` | `loaded` | systemd has loaded the unit definition |
| `ActiveState` | `inactive` | The service is not currently active |
| `SubState` | `dead` | No running service process is reported for this unit |
| `UnitFileState` | `static` | The unit is not configured as an enableable unit in the usual way |

The `static` state is not, by itself, a service failure. The earlier [Ticket 004 — Ubuntu web service stopped](../tickets/004-ubuntu-stopped-web-service.md) documents that this lab unit has no `[Install]` section and is started manually with `systemctl start testweb`. That is consistent with the `static` state shown here.

The `curl` command exited with code 7 because it could not establish a TCP connection to `127.0.0.1:8080`. At the time of the check, the local endpoint did not accept a connection on that address and port. This is consistent with the systemd output showing the `testweb` unit as `inactive/dead`.

No HTTP response or status code was received: the connection failed before an HTTP exchange could take place. This check does not establish whether the application would respond correctly after the service is started.

## Relationship to existing work

This case extends Ticket 004 in two ways:
- The helper's optional systemd inspection reads the unit state and key properties.
- A local `curl` request checks whether the expected HTTP endpoint currently accepts a connection.

Together, the observations are consistent: the unit is loaded but stopped, and the local endpoint does not accept a connection while it is stopped.

## Scope and limitations

This exercise did **not**:
- Start or stop the service.
- Enable the service at boot.
- Read the unit file contents during these commands.
- Inspect recent service logs.
- Inspect network interfaces, routes, or listening sockets.
- Verify the HTTP response after starting the service.

The `curl` request did not establish a connection, so application-level behavior was not tested. No root cause beyond the observed stopped service state is claimed.

## Next verification steps

In a separate, explicitly authorized lab exercise, the analyst can:
1. Inspect the unit definition with `systemctl cat testweb`.
2. Read recent logs with `journalctl -u testweb -n 30 --no-pager`.
3. If the goal is to test the running application, start the lab service with the authorized state-changing command `sudo systemctl start testweb`.
4. Check the state with `systemctl status testweb --no-pager`.
5. Retry `curl -i --max-time 3 http://127.0.0.1:8080/` and document the HTTP response, if one is returned.

The start command above is a proposed next step only; it was not run during this exercise.

## Result

**Read-only service-state inspection: successful. Endpoint connectivity check: attempted; connection refused while the service was inactive.**

The helper read the `testweb` systemd state consistently on two consecutive runs. The subsequent local `curl` request could not connect to port 8080, which is consistent with the stopped state. No service state or system configuration was changed.
