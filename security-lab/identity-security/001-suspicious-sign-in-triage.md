# 001: Suspicious sign-in triage — read-only identity investigation

**Status:** Proposed lab exercise — query not executed  
**Environment:** Microsoft Entra ID / Log Analytics example  
**Role:** Helpdesk L1 evidence collection; identity or SOC team owns incident determination and containment

## Scenario

A user reports an unexpected MFA prompt and says they did not attempt to sign in. The analyst must collect enough information for an identity/security team to assess whether the activity is legitimate, suspicious, or inconclusive.

This is a simulated case. No real user, tenant, sign-in, IP address, or MFA event is represented.

## 1. User-safe intake

Ask:
- Did you initiate a sign-in at the reported time?
- Did you approve or deny the MFA prompt?
- Did you enter a password or one-time code after following a link?
- Were you traveling, using a VPN, or using a new device?
- Did you receive multiple prompts in a short period?

Do not ask the user to disclose their password, one-time code, or recovery code. Use an approved independent channel to contact the user.

## 2. Evidence to collect

| Field | Why it matters |
|---|---|
| Time and time zone | Establishes the incident timeline |
| User principal name | Identifies the account in authorized logs |
| IP address | Supports correlation; does not establish identity by itself |
| Application and client | Identifies the resource and sign-in path |
| Device and operating system | Helps compare with known user activity |
| Authentication requirement and result | Shows the authentication path and outcome |
| Conditional Access result | Helps explain policy evaluation |
| User confirmation | Adds context from an independent contact |

## 3. Example KQL query

The following is a read-only example adapted from Microsoft's compromised-identity SOP guidance. Replace the example account only inside an authorized lab workspace. The query has not been executed as part of this portfolio.

    SigninLogs
    | where UserPrincipalName =~ "user@example.com"
    | where TimeGenerated > ago(48h)
    | project
        TimeGenerated,
        IPAddress,
        Location,
        AppDisplayName,
        AuthenticationRequirement,
        ConditionalAccessStatus,
        ClientAppUsed
    | order by TimeGenerated desc

The example email uses a reserved domain. The query requires the relevant Entra sign-in data to be ingested and accessible in the workspace. A missing result does not prove that no sign-in occurred.

## 4. Interpretation checklist

- Compare timestamps with the user's report, accounting for time zones.
- Compare application, client, and device with the expected work pattern.
- Review authentication and Conditional Access outcomes.
- Compare IP and location with known VPN use and other context.
- Look for repeated failures, unexpected successes, or MFA prompts the user does not recognize.
- Correlate with email and endpoint alerts if available.
- Record alternative explanations and missing telemetry.

Do not conclude that an account is compromised based only on an unfamiliar location or IP address.

## 5. Escalation criteria

Escalate promptly when:
- The user denies initiating the sign-in and an unexpected successful sign-in exists.
- The user approved an unexpected MFA request or disclosed a one-time code.
- There are suspicious changes to authentication methods, forwarding rules, or privileged roles.
- Sign-in events correlate with a reported phishing message or suspicious endpoint activity.
- The evidence is incomplete but the potential impact is significant.

Password reset, authentication-method changes, token/session revocation, and account disablement must follow the organization's authorized identity-response procedure.

## 6. Analyst handoff

**User and ticket reference:**  
**Reported time / time zone:**  
**User statement:**  
**Sign-in events reviewed and time range:**  
**Applications / clients / devices:**  
**Authentication and Conditional Access results:**  
**IP/location observations and caveats:**  
**Related email or endpoint evidence:**  
**Assessment and confidence:**  
**Actions performed:**  
**Actions requiring authorization:**  
**Requested next step / owner:**  

## Verification and limitations

This is a proposed query and tabletop procedure. It has not been run against a live or test tenant. No containment or recovery action is claimed.

## References

- [Microsoft Defender XDR — Compromised identity incident response SOP template](https://learn.microsoft.com/en-us/defender-xdr/sop-documentation-template)
- [NIST NICE Framework](https://www.nist.gov/itl/applied-cybersecurity/nice/nice-framework-resource-center/occupations-jobs-and-work-roles)
