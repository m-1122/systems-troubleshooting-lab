# 002: systemd status and endpoint check for the testweb service

**Status:** Observed execution in personal lab — stopped-state diagnosis, successful HTTP verification after service start, and final stop verification  
**Date:** 2026-12-20  
**Environment:** Ubuntu 24.04.3 LTS VM, reached through SSH  
**Tools:** `linux-triage.sh` with `--service testweb`; `curl`; `systemctl`

## Objective

Inspect the systemd state of the existing `testweb` unit, verify its local HTTP endpoint while stopped, start the test service in the authorized personal lab and confirm that the endpoint responds, then stop it and verify that the original stopped state is restored.

## 1. Read-only inspection while stopped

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

The local endpoint was checked while the unit was inactive:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Observed output:

```text
curl: (7) Failed to connect to 127.0.0.1 port 8080 after 0 ms: Couldn't connect to server
```

This showed that no process accepted a TCP connection on `127.0.0.1:8080` at that time.

## 2. Start the test service and verify the endpoint

In the authorized personal lab, the service was started with:

```bash
sudo systemctl start testweb
```

The local HTTP endpoint was checked again:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Observed response:

```http
HTTP/1.0 200 OK
Server: SimpleHTTP/0.6 Python/3.12.3
Date: Sun, 20 Dec 2026 16:10:18 GMT
Content-type: text/html
Content-Length: 11
Last-Modified: Fri, 04 Dec 2026 15:43:42 GMT

testweb OK
```

The request received HTTP `200 OK`, and the response body was `testweb OK`. This confirms that the local endpoint accepted the connection and returned the expected test content after the service was started.

The HTTP response identifies the server as Python's `SimpleHTTP/0.6` running on Python 3.12.3.

## 3. Stop the service and verify the final state

After the network and socket inspection, the service was stopped again in the personal lab. The final state was checked with:

```bash
systemctl is-active testweb || true
```

Observed output:

```text
inactive
```

The endpoint was checked once more:

```bash
curl -i --max-time 3 http://127.0.0.1:8080/
```

Observed output:

```text
curl: (7) Failed to connect to 127.0.0.1 port 8080 after 0 ms: Couldn't connect to server
```

This verifies that the service was inactive and the local endpoint no longer accepted connections at the end of the exercise. The test service was returned to its original stopped state.

## Interpretation

| Field | Observed value | Meaning |
|---|---|---|
| `LoadState` | `loaded` | systemd has loaded the unit definition |
| `ActiveState` | `inactive` initially and at final check | The service was stopped at the beginning and after the exercise |
| `SubState` | `dead` during initial helper checks | No running service process was reported during the initial inspection |
| `UnitFileState` | `static` | The unit is not configured as an enableable unit in the usual way |

The `static` state is not, by itself, a service failure. The earlier [Ticket 004 — Ubuntu web service stopped](../tickets/004-ubuntu-stopped-web-service.md) documents that this lab unit has no `[Install]` section and is started manually with `systemctl start testweb`. That is consistent with the `static` state shown here.

The first `curl` attempt failed because the service was stopped. After the service was started, the second `curl` request returned HTTP `200 OK` and the expected response body. After stopping the service again, the final check showed `inactive` and the endpoint connection failed once more. These before/during/after observations are consistent with the service state determining whether the local endpoint is available.

The systemd properties were not collected again after the start command; the post-start verification was performed at the HTTP endpoint using `curl`. The final `systemctl is-active` check confirmed the stopped state after cleanup.

## Relationship to existing work

This case extends Ticket 004 by using the triage helper's optional systemd inspection and recording a functional before/after endpoint test. It demonstrates a basic troubleshooting sequence:
1. Inspect service state without changing the system.
2. Check the endpoint and capture the connection failure.
3. Start the authorized test service.
4. Repeat the endpoint check and verify the HTTP response.
5. Stop the test service and verify that the stopped state is restored.

## Scope and limitations

This exercise:
- Read the systemd unit state twice without modifying it.
- Tested the local endpoint while the unit was stopped.
- Started the test service in the personal lab using `sudo systemctl start testweb`.
- Verified a successful local HTTP response after the start.
- Stopped the test service again and verified `inactive` plus a failed local endpoint connection.

This exercise did **not**:
- Enable the service at boot.
- Change the unit file or application configuration.
- Inspect recent service logs during this sequence.
- Test access from another machine or from outside the VM.

The successful check is limited to the local endpoint `127.0.0.1:8080`. It does not establish external network reachability or production readiness.

## Further verification

For a deeper follow-up, an analyst could:
1. Inspect the unit definition with `systemctl cat testweb`.
2. Review recent logs with `journalctl -u testweb -n 30 --no-pager`.
3. Test the endpoint from another authorized machine if remote access is part of the requirement.

These are proposed follow-up checks; they were not performed as part of this case.

## Result

**Stopped-state diagnosis: successful. Recovery action in the personal lab: performed and functionally verified (HTTP 200 OK). Cleanup: successful; service returned to inactive and local endpoint unavailable.**

The service was initially loaded but inactive/dead, and the endpoint refused a connection. After starting the test service, the local endpoint returned HTTP `200 OK` with the body `testweb OK`. After stopping it again, the final check confirmed `inactive` and the endpoint refused a connection. The service was not enabled at boot and no unit or application configuration was changed.
