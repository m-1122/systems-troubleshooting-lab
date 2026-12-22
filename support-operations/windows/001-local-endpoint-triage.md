# 001: Local Windows endpoint triage

**Status:** Observed execution on the author's personal Windows computer — initial PowerShell run completed  
**Date:** 2026-12-20  
**Environment:** Local Windows session; Windows PowerShell 5.1  
**Tool:** `Get-EndpointTriage.ps1`

## Objective

Run the repository's read-only endpoint triage script locally in Windows PowerShell and review the operating-system, local-disk, and selected service results. Network details were deliberately not collected.

## Script retrieval and execution

The script was downloaded from the repository into the user's local `IT-Lab` directory and unblocked. Its SHA-256 hash at the time of download was:

```text
4C696C8FB2E94899465C952DF8C77FD7BF7076FAD8E2961A9683E5CBBB0D8DD7
```

The first attempt to run the script was blocked by the machine's PowerShell execution policy. The user then set a process-scoped execution-policy bypass for the current PowerShell session and ran the script. This was a temporary, session-only setting; no machine-wide or user-wide execution-policy change is recorded here.

The PowerShell version reported by the user was:

```text
Major  Minor  Build  Revision
5      1      26100  10248
```

## Observed local disk result

The script returned:

| Drive | File system | Size | Free space | Free percentage |
|---|---|---:|---:|---:|
| C: | NTFS | 474.72 GB | 74.61 GB | 15.7% |

These are the values observed in the supplied script output. No cleanup or disk modification was performed as part of this collection.

## Observed Windows service results

The script returned:

| Service | Found | State | Start type |
|---|---|---|---|
| Print Spooler (`Spooler`) | Yes | Running | Automatic |
| Background Intelligent Transfer Service (`BITS`) | Yes | Running | Automatic |
| Windows Update (`wuauserv`) | Yes | Stopped | Manual |

A stopped service configured for manual start is not, on its own, evidence of a fault. This script reports state and start mode; it does not determine whether Windows Update is currently required or whether an update operation is pending. No service was started, stopped, or reconfigured during this triage run.

## Network collection

Network collection was skipped as intended:

```text
Name   : NetworkConfiguration
Status : SKIPPED
Data   : Not collected. Re-run with -IncludeNetworkDetails only when authorized.
```

No IP addresses, gateways, DNS servers, or other network configuration were collected in this run.

## Validation result and limitations

**Initial local Windows triage run: successful for the disk and selected-service sections shown in the supplied output.**

This exercise demonstrates that the script can return local disk capacity and selected Windows service state under Windows PowerShell 5.1. It also confirms that network collection can remain skipped by default.

The user did not include the script's OperatingSystem section in the shared output excerpt, so this report does not reproduce or claim specific Windows edition, build, boot time, or uptime values. The hash identifies the downloaded script at that time; it is not a digital signature or independent proof of publisher identity.

This exercise did **not**:
- Collect network details.
- Change disks, services, accounts, or network settings.
- Install software or connect to remote systems.
- Verify Windows Update functionality or diagnose a fault in any of the listed services.

## Result

**Read-only collection of local disk and selected service information: successful.** The script returned the supplied C: volume and service results. Network details were skipped. No remediation was attempted or claimed.
## Version 1.1.0 status

This historical report documents an earlier revision of the script. It does not validate the later version 1.1.0 changes (structured findings, disk thresholds, and JSON export). Version 1.1.0 requires a new Windows PowerShell 5.1 execution and Pester test run before those features can be claimed as validated.

## Version 1.1.0 live validation

**Status:** Observed local execution completed in Windows PowerShell 5.1  
**Execution date:** Not captured in the supplied console output  
**Script version:** 1.1.0  
**Network collection:** Skipped by default

The updated script was executed against the author's local Windows endpoint. The supplied output showed:

| Check | Observed result |
|---|---|
| Operating system | Microsoft Windows 11 Home |
| Version / build | 10.0.26300 / 26300 |
| Architecture | 64-bit |
| Last boot | 2026-12-22 17:50:11 |
| Uptime at collection | 6.3 hours |
| C: file system | NTFS |
| C: capacity | 474.72 GB |
| C: free space | 74.05 GB (15.6%) |
| Print Spooler | Found; Running / Automatic |
| BITS | Found; Running / Automatic |
| Windows Update (wuauserv) | Found; Stopped / Manual |
| Network configuration | SKIPPED |

The report summary returned OverallStatus: OK and FindingCount: 0. This is consistent with the configured default disk thresholds: 15.6% free space is above the 15% warning threshold and well above the 5% critical threshold. A stopped service with Manual start type is reported as evidence and is not automatically treated as a fault.

### Pester verification

The author also executed the Pester 6.3.0 test suite under Windows PowerShell 5.1:

| Result | Count |
|---|---:|
| Passed | 6 |
| Failed | 0 |
| Skipped | 0 |
| Inconclusive | 0 |

The tests use mocked CIM responses. They validate the report contract, threshold logic, missing-OS-data handling, parameter validation, and JSON export/overwrite behavior. They do not prove every optional mode against the live endpoint.

### Remaining validation limits

- The base collection and default network-skip behavior were verified on the live endpoint.
- The optional IncludeNetworkDetails mode has not yet been run against the live endpoint.
- JSON export and overwrite protection passed the Pester test using test data; a separate live export was not included in the supplied console output.
- No remediation was performed. No service, disk, account, or network configuration was changed.
- Hostname and network identifiers were not included in the published evidence.

**Version 1.1.0 status:** Pester test suite passed and live base-mode collection succeeded. Optional live network collection and a separate live JSON-export check remain unverified.
