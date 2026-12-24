# 004: Windows failed sign-in investigation — Security Event ID 4625

**Status:** Observed personal-lab investigation documented; root cause not confirmed  
**Target role:** IT Support / Service Desk L1  
**Scope:** Local Windows Security log; read-only investigation

## Scenario and objective

This document records an observed investigation of three existing Security Event ID 4625 records on a personal Windows endpoint. It is not evidence of a production incident.

Microsoft documents Event ID 4625 as a failed logon event. It is recorded on the computer where the logon attempt was processed.

## References

- [Microsoft: Event 4625 — An account failed to log on](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625)
- [Microsoft: Audit Logon](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/audit-logon)
- [PowerShell: Get-WinEvent](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent)

## Observed investigation — 2026-12-22 to 2026-12-24

### Evidence collected

Three Security Event ID 4625 records were identified:

| Date | Time (local system time) | Record ID |
|---|---:|---:|
| 2026-12-22 | 22:56:36 | 2713750 |
| 2026-12-23 | 22:40:12 | 2718130 |
| 2026-12-24 | 19:59:33 | 2721291 |

The following values were observed in all three records:

| Field | Observed value |
|---|---|
| Event ID | 4625 |
| LogonType | 2 — Interactive |
| Status | 0xC000006D |
| SubStatus | 0xC0000380 |
| ProcessName | svchost.exe |
| Process ID | 0x950 (2384) |
| IpAddress | 127.0.0.1 |
| LogonProcessName | User32 |
| AuthenticationPackageName | Negotiate |
| TargetUserName | - (not identified in collected fields) |
| TargetDomainName | - (not identified in collected fields) |

The loopback address indicates local-host context in the recorded field. It does not identify the initiating component or prove the origin of the underlying request.

### Process and service context

The event process ID 0x950 converts to decimal PID 2384. The command tasklist /svc /fi "PID eq 2384" listed multiple services hosted by the same svchost.exe process, including Appinfo, BDESVC, BITS, hns, IKEEXT, iphlpsvc, LanmanServer, Schedule, SharedAccess, ShellHWDetection, Themes, UserManager, UsoSvc, Winmgmt, and WpnService.

The process start time was observed as 2026-12-24 15:03:51. Selected service checks showed UserManager, UsoSvc, Winmgmt, and WpnService running at the time checked.

**Evidence boundary:** services sharing a svchost.exe process are not thereby proven to have initiated the failed logon. The available evidence does not attribute the event to a specific hosted service.

### Temporal correlation with System log

Nearby Kernel-Power Event ID 566 records were found:

| Date | Time | Event detail |
|---|---:|---|
| 2026-12-22 | 22:56:33 | InputHid |
| 2026-12-23 | 22:40:11 | InputAccelerometer |
| 2026-12-23 | 22:40:59 | SessionUnlock |
| 2026-12-24 | 19:58:34 | InputHid |
| 2026-12-24 | 19:59:04 | SessionUnlock |
| 2026-12-24 | 19:59:12 | InputHid |

These records occurred close in time to the corresponding 4625 events. This is a recurring temporal association in the observed sample, not proof of causation. No direct evidence links the Kernel-Power transitions to the failed authentication attempts.

A search of the latest 500 System events for a provider name containing UserManager returned no matching records. This does not establish that UserManager was or was not involved.

## L1 assessment

### Confirmed facts

- Three Security Event ID 4625 records were identified across the dates listed above.
- The collected records shared the same observed logon and authentication fields.
- LogonType was 2 and the recorded source address was 127.0.0.1.
- The recorded process was svchost.exe, PID 2384.
- Multiple services were hosted by that process.
- Nearby Kernel-Power Event ID 566 records were observed.

### Hypotheses — not confirmed

- A local Windows component may be involved.
- The events may be associated with session-related activity.

### Unknowns and limitations

- The initiating service or component was not identified.
- The target account was not identified in the collected fields.
- The temporal relationship does not establish that Kernel-Power events caused the 4625 records.
- No root cause was established.

**Final assessment: Root cause not confirmed.** Available evidence is insufficient to identify the initiating component, target account, or underlying cause.

## Safe L1 checks and escalation

Subject to the organization's procedure:

- Confirm the affected account and device with the user.
- Check keyboard layout, Caps Lock, and whether the expected account name is being used.
- Establish whether the problem affects one application, one device, or multiple devices.
- Check whether a legitimate password change, device replacement, saved credential, or scheduled task may explain the timing.
- Check account lockout or disabled state only through an authorized administrative view and when permitted.

Escalate under local policy when there are repeated unexpected failures, a privileged or service account is involved, source details are unfamiliar, multiple users or devices are affected, or account compromise is suspected.

Never ask for passwords, generate repeated bad-password attempts against a real account, alter auditing policy, or disable security controls merely to make the lab pass.

## Ticket/report template

- **User symptom and impact:**
- **Scope:** device, account type, affected users, time window
- **Evidence:** sanitized event time, Event ID, logon type, status/substatus, source context
- **Confirmed facts:**
- **Hypothesis / alternative explanations:**
- **Safe checks performed:**
- **Actions deliberately not performed:**
- **L1 outcome:** resolved / monitoring / escalated
- **Escalation reason and receiving team:**
- **Verification and remaining limitations:**

## Privacy and publication

Security logs can contain usernames, domain names, hostnames, IP addresses, and operational metadata. Replace identifiers with synthetic values before publishing. Never publish raw event XML or unredacted exports.

## Collector validation — local Windows lab

**Status:** Limited functional validation completed in Windows PowerShell 5.1 on the author's personal Windows endpoint.

| Check | Observed result |
|---|---|
| PowerShell parser | No syntax errors |
| Read-only query, last 72 hours, maximum 10 records | Three Event ID 4625 records returned; Record IDs matched the three events documented above |
| `HoursBack = 0` | Rejected by `ValidateRange(1, 720)` |
| `MaxEvents = 0` | Rejected by `ValidateRange(1, 1000)` |
| One-hour window with no matching events | No records returned; `-Verbose` displayed the expected no-match message |

The script was launched in a separate PowerShell process with `-ExecutionPolicy Bypass`; no machine-wide or user-wide execution-policy setting was changed. The collector performs read-only event retrieval. These checks are a limited local functional validation, not a Pester suite, CI run, security audit, or production validation. The investigation's root cause remains unconfirmed.

## Validation checklist

- [x] Local Security log was accessible in an elevated PowerShell session.
- [x] Existing Event ID 4625 records were inspected.
- [x] Nearby System log records were checked for temporal correlation.
- [x] Evidence and hypotheses were separated; causation was not inferred from timing.
- [x] New Get-FailedLogonTriage.ps1 collector executed with limited functional validation in Windows PowerShell 5.1.

**Investigation status:** L1 evidence collection and limited local collector validation completed; root cause not confirmed. The collector has not undergone Pester, CI, or production validation. No Windows security configuration changes were performed during this investigation.