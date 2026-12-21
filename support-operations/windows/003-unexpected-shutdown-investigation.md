# 003: Investigation of unexpected Windows shutdowns

**Status:** Observed Windows System event-log evidence; root cause not established  
**Date:** 2026-12-21  
**Environment:** Personal Windows computer; Windows PowerShell 5.1  
**Scope:** System log events related to startup, shutdown, and unexpected restart

## Objective

Review recent Windows startup and shutdown events, inspect the available Kernel-Power 41 event data, and search selected event sources in the minutes surrounding two unexpected shutdown reports. The investigation was read-only.

## Initial event review

The System log query covered the preceding 14 days and selected event IDs 1074, 6005, 6006, 6008, and 41.

Observed records included:

- Event ID 1074 (User32): documented shutdown or restart initiation, including several user-requested shutdowns and one restart initiated by a process running as SYSTEM.
- Event ID 6005 (EventLog): the Event Log service started.
- Event ID 6006 (EventLog): the Event Log service stopped.
- Event ID 6008 (EventLog): Windows reported that the previous shutdown was unexpected.
- Event ID 41 (Microsoft-Windows-Kernel-Power): Windows detected that the system restarted without a clean shutdown.

Events 6005 and 6006 describe the Event Log service lifecycle. They are useful for constructing a startup/shutdown timeline but are not, by themselves, proof of a hardware or operating-system fault. Event 1074 records an initiated shutdown or restart; its presence is distinct from an unexpected power-loss report.

## Two unexpected shutdown reports

The 6008 messages reported the previous shutdown times below. The corresponding 41 and 6008 records were written after the system came back up.

| Date | Previous shutdown time reported by event 6008 | Kernel-Power 41 record time | EventLog 6008 record time |
|---|---:|---:|---:|
| 2026-12-15 | 15:59:54 | 16:24:35 | 16:24:40 |
| 2026-12-17 | 22:56:28 | 23:19:49 | 23:19:55 |

The timestamps are reproduced as displayed by the local Windows event viewer/PowerShell output. The time-zone setting was not independently recorded in this exercise.

## Kernel-Power 41 event data

The event XML was read and the EventData fields extracted.

| Field | 2026-12-15 event | 2026-12-17 event |
|---|---:|---:|
| BugcheckCode | 0 | 0 |
| BugcheckParameter1–4 | 0x0 | 0x0 |
| SleepInProgress | 0 | 0 |
| PowerButtonTimestamp | 0 | 0 |
| ConnectedStandbyInProgress | true | false |
| BugcheckInfoFromEFI | false | false |
| WHEABootErrorCount | 0 | 0 |

A BugcheckCode of zero means these event records do not provide a nonzero bugcheck code. It does not prove that no system fault occurred. A PowerButtonTimestamp of zero means the event data contains no nonzero button timestamp; it does not identify what caused the shutdown. The ConnectedStandbyInProgress value was true for the 15 December event and false for the 17 December event. This is a context clue for further investigation, not proof that sleep/standby caused the event.

## Correlation around the two events

Two 20-minute windows were queried in the System log around the 6008-reported previous shutdown times. The filter selected event IDs 41, 6008, 1001, 46, 161, 42, and 107, plus events from provider `Microsoft-Windows-WHEA-Logger`.

The returned selected records in both windows were limited to:

- Kernel-Power event ID 41.
- EventLog event ID 6008.

No matching records from the other selected IDs or WHEA-Logger provider were returned in those windows. This is a bounded query result; it does not establish that no other relevant events or evidence exist elsewhere.

## Boot performance log query

A query for event ID 100 in `Microsoft-Windows-Diagnostics-Performance/Operational` over the preceding 14 days returned no matching events.

A separate attempt to query the log metadata with `Get-WinEvent -ListLog` returned an access-denied error followed by a no-matching-log message. Because the metadata query did not complete successfully, the log's enabled/available state was not established. No boot-duration value is claimed.

## Interpretation and limitations

The collected evidence confirms two instances where Windows recorded an unexpected previous shutdown and a subsequent restart. For both Kernel-Power 41 records, the available event data contained zero bugcheck code, zero power-button timestamp, and zero WHEA boot-error count.

The records do **not** determine whether the original cause was a hang, crash, sudden loss of power, firmware/driver issue, or another condition. The 15 December standby-related field warrants further contextual review, but does not establish causation. No user recollection of a visible blue screen, freeze, or power interruption was included in the evidence supplied for this report.

No remediation was attempted. No power, sleep, driver, firmware, or event-log settings were changed.

## Result

**Event collection and timeline correlation: successful. Root cause: unknown. User-visible impact and exact failure mechanism: not established.**

The report records two unexpected shutdowns, the event-log timestamps, selected Kernel-Power 41 fields, the bounded correlation results, and the inconclusive boot-performance log query. It does not claim a confirmed hardware or software fault.

## Follow-up options (not performed)

1. Ask the device user whether either date involved a blue screen, freeze, forced power-off, battery depletion, or unexpected restart.
2. If a repeat occurs, record the exact symptom and time, then inspect System and Application events immediately before and after the occurrence.
3. Review any available Reliability Monitor history and crash dump evidence, if present and authorized.
4. Revisit boot-performance logging only after confirming the log is available and readable under the appropriate permissions.

Any future diagnosis should correlate multiple independent sources rather than treating Kernel-Power 41 as a root-cause identifier.
