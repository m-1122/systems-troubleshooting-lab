# 002: Investigation of recurring VirtualBox network filter driver events

**Status:** Observed Windows event-log and adapter-state evidence; root cause not established  
**Date:** 2026-12-21  
**Environment:** Personal Windows computer; Windows PowerShell 5.1  
**Components:** VirtualBox NDIS6 Bridged Networking Driver (`VBoxNetLwf`), Windows network adapters, System event log

## Objective

Investigate repeated System log errors from the `VBoxNetLwf` provider, compare the event history with the current driver and network-adapter state, and document the findings without changing network configuration.

## Evidence collection

The following read-only checks were performed in Windows PowerShell:

- Queried the `VBoxNetLwf` system driver through `Win32_SystemDriver`.
- Queried VirtualBox network filter bindings with `Get-NetAdapterBinding -AllBindings`.
- Collected network adapter state with `Get-NetAdapter -IncludeHidden`.
- Counted and listed System log events from provider `VBoxNetLwf`, event ID `12`, over the preceding seven days.
- Queried Windows Firewall service state and firewall profile status separately.

No adapter, driver, firewall profile, or binding was disabled or reconfigured during this investigation.

## Observed event history

The query returned 12 error-level events (event ID 12) from provider `VBoxNetLwf`. They occurred in six timestamp pairs:

| Date | Local time | Events at timestamp |
|---|---:|---:|
| 2026-12-18 | 03:24:59 | 2 |
| 2026-12-19 | 13:04:49 | 2 |
| 2026-12-20 | 00:59:18 | 2 |
| 2026-12-20 | 12:54:33 | 2 |
| 2026-12-21 | 02:06:41 | 2 |
| 2026-12-21 | 19:12:57 | 2 |

The event message reported an internal driver error on `\\Device\\VBoxNetLwf`.

The repeated pairs should not be described as 12 independent incidents. The available output establishes six timestamps with two events at each timestamp; it does not establish why each pair was emitted.

## Current driver and binding state

The CIM query returned:

| Property | Observed value |
|---|---|
| Driver name | `VBoxNetLwf` |
| State | `Running` |
| Started | `True` |
| Start mode | `System` |
| Driver path | `C:\\Windows\\System32\\DRIVERS\\VBoxNetLwf.sys` |

The VirtualBox NDIS6 Bridged Networking Driver binding was enabled on these adapters:

| Adapter | Binding |
|---|---|
| Wi-Fi | Enabled |
| Radmin VPN | Enabled |
| Ethernet 2 (VirtualBox Host-Only Ethernet Adapter) | Enabled |
| OpenVPN TAP-Windows6 | Enabled |

The user reported that Radmin VPN is no longer used and that OpenVPN is used occasionally for TryHackMe labs. This is usage context supplied by the user, not proof that either VPN was connected when the logged events occurred.

The adapter inventory showed:

- Wi-Fi: `Up`, link speed 866.7 Mbps.
- Radmin VPN: `Up`, link speed 100 Mbps.
- Ethernet 2 (VirtualBox Host-Only Ethernet Adapter): `Up`, link speed 1 Gbps.
- OpenVPN TAP-Windows6: `Disconnected`.
- OpenVPN Data Channel Offload adapters: `Disconnected`.

An adapter showing `Up` does not, by itself, prove an active VPN tunnel or a working end-to-end connection. The OpenVPN TAP adapter was disconnected at the time of collection. No adapter MAC addresses or private network identifiers are included in this report.

## Related firewall observations

During the same troubleshooting session, the Windows Firewall service (`MpsSvc`) and Base Filtering Engine (`BFE`) were both `Running` with `Automatic` start type. Domain, Private, and Public firewall profiles were enabled.

Two event ID `2042` entries from Windows Firewall With Advanced Security were observed at 2026-12-21 19:13:03. Their message reported a configuration-read failure with access denied. The later PowerShell query successfully returned the firewall profile state. These observations do not establish the cause of the two historical event entries or prove that firewall policy was fully healthy in every respect.

## Interpretation

The evidence confirms that the VirtualBox network filter driver was running when queried, while its System log provider had recorded 12 error-level events across six paired timestamps during the preceding seven days. The filter binding was enabled on four network adapters, including Radmin VPN and OpenVPN TAP-Windows6.

The current state and event history are not contradictory: a driver can be running at the time of inspection even though it logged earlier errors. The evidence does **not** establish that the events caused a user-visible network outage, that the VPN adapters caused the errors, or that VirtualBox is currently malfunctioning.

No root cause is assigned. Further correlation would require event details around each timestamp, VirtualBox version and driver provenance, and a controlled comparison with the actual network use at the time. Those checks have not been performed in this case.

## Result

**Evidence collection: successful. Root cause: undetermined. User-visible network impact: not established.**

The investigation identified six paired timestamps for recurring `VBoxNetLwf` event ID 12 errors, confirmed the driver was currently running, and recorded the current binding and adapter states. No remediation was attempted.

## Follow-up options (not performed)

1. Record the installed VirtualBox version and verify the installed driver package through the vendor's supported tools.
2. Correlate each event timestamp with surrounding System and application events.
3. If a reproducible network symptom exists, test one authorized network path at a time and record the result before changing any binding.
4. Consider removing unused software only after confirming it is no longer required and following the application's supported uninstall process.

Do not disable the VirtualBox filter on active adapters solely because these events exist. Any change should be justified by a reproducible symptom and followed by a connectivity check.
