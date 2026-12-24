# 004: Windows failed sign-in investigation — Security Event ID 4625

**Status:** Proposed personal-lab exercise — not yet executed or validated  
**Target role:** IT Support / Service Desk L1  
**Scope:** Local Windows Security log; read-only investigation

## Scenario and objective

A user reports: "I cannot sign in to Windows." Use Event Viewer and PowerShell to inspect existing failed-logon records (Event ID 4625), interpret the evidence, and write a concise L1 ticket. This is a practice scenario, not a real incident. Use only a personal device or an authorized lab.

Microsoft documents Event ID 4625 as a failed logon event. It is recorded on the computer where the logon attempt was processed. Depending on the target resource and logon path, that may be a workstation, member server, or domain controller.

## References

- [Microsoft: 4625(F) — An account failed to log on](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625)
- [Microsoft: Audit Logon](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/audit-logon)
- [PowerShell: Get-WinEvent](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent)

## Step 1 — establish scope

Record the user's exact symptom, approximate start time, affected device, account type (local or domain), whether other users are affected, and whether a safe workaround exists. Confirm identity through the approved support process. Never ask the user to disclose their password.

## Step 2 — check the Security log

Run in PowerShell:

    Get-WinEvent -ListLog Security | Select-Object LogName, IsEnabled, RecordCount

This is an inventory check only. Do not enable auditing or change local/domain policy as part of this exercise.

## Step 3 — query existing failed-logon events

From the repository root, after reviewing the script, run:

    .\support-operations\powershell\Get-FailedLogonTriage.ps1 -HoursBack 24 -MaxEvents 100

The script reads the local Security log and returns selected fields only. If PowerShell reports an access or permissions error, record it and follow the authorized administrator/escalation path. Do not weaken the machine's security policy to make the exercise work.

An equivalent one-off query is:

    Get-WinEvent -FilterHashtable @{ LogName = 'Security'; Id = 4625; StartTime = (Get-Date).AddHours(-24) } -MaxEvents 100

## Step 4 — interpret evidence, not assumptions

Review these fields together:

| Field | What it helps establish |
|---|---|
| EventTime / RecordId | When the event was recorded and its local sequence |
| TargetUserName / TargetDomainName | Which account name was presented |
| Status / SubStatus | Windows-reported failure codes; compare them with Microsoft's event reference |
| LogonType | Whether the attempt was interactive, network, service, remote-interactive, etc. |
| WorkstationName / IpAddress | Available source context; fields may be blank or "-" |
| AuthenticationPackageName / LogonProcessName | Authentication path context |

A single 4625 is not proof of an attack. A mistyped password, stale saved credential, scheduled task, service, remote access attempt, or another device can produce failed-logon events. Repeated attempts, unusual source context, privileged accounts, and unexpected logon types warrant closer review and may require security escalation.

Do not infer the root cause from the event ID alone. Separate confirmed facts from hypotheses and state what evidence is missing.

## Step 5 — safe L1 checks and escalation

Subject to the organization's procedure:

- Confirm the affected account and device with the user.
- Check keyboard layout, Caps Lock, and whether the expected account name is being used.
- Establish whether the problem affects one application, one device, or multiple devices.
- Check whether a legitimate password change, device replacement, saved credential, or scheduled task may explain the timing.
- Check account lockout/disabled state only through an authorized administrative view and when permitted.

Escalate under local policy when there are repeated unexpected failures, a privileged or service account is involved, source details are unfamiliar, multiple users/devices are affected, or account compromise is suspected. For a domain-account lockout, a domain controller may hold related evidence such as Event ID 4740; this local collector does not prove that condition.

Never reset a password, unlock an account, alter auditing policy, or disable controls merely to make the lab pass. Do not generate repeated bad-password attempts against a real account. If a controlled event needs to be generated later, use a disposable local lab account and a deliberate one-attempt test plan.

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

Security logs can contain usernames, domain names, hostnames, IP addresses, and operational metadata. Replace identifiers with synthetic values such as LabUser01, LAB, WIN-LAB01, and 192.0.2.10 before publishing. Never publish raw event XML or unredacted exports.

## Validation checklist

- [ ] Script reviewed and syntax checked in Windows PowerShell 5.1.
- [ ] A local read-only query completed successfully.
- [ ] Event fields were compared with the Microsoft documentation.
- [ ] If no records appeared, audit settings and the correct event source were considered; no absence-of-evidence claim was made.
- [ ] A concise L1 ticket was completed with facts separated from hypotheses.
- [ ] All account, host, domain, and network identifiers were sanitized.

**Current result:** Not tested. This draft does not claim that any log records were collected, a diagnosis was made, or a fix was successful.