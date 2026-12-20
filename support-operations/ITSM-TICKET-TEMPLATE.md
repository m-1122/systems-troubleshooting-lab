# ITSM Ticket Template — Service Desk L1

Use this template for a completed support exercise. Keep the report concise enough for another analyst to take over without repeating the user's story.

## Ticket metadata

- **Ticket ID:**
- **Created at / time zone:**
- **Requester / affected user:** use a synthetic account in public lab examples
- **Affected device / asset:**
- **Service / application:**
- **Category / subcategory:**
- **Impact:** low / medium / high (use the employer's definitions)
- **Urgency:** low / medium / high (use the employer's definitions)
- **Priority:** assigned according to the employer's matrix
- **Status:** new / assigned / in progress / pending user / pending vendor / resolved / closed
- **Assigned group / owner:**

## User report

Write the symptom in the user's own words where useful. Record:
- What is not working?
- When did it start?
- Who or what is affected?
- Is there a workaround?
- What changed recently?
- What is the business impact?

Do not insert assumptions into the user's statement.

## Environment

- OS and version:
- Device type:
- Application / version:
- Network context: office / home / VPN / Wi-Fi / wired
- Relevant account or group context:
- Recent changes:

## Initial response to the user

**Acknowledgement sent at:**  
**Message:**  
**Next update promised by:**  

Use plain language. Avoid unnecessary jargon and do not promise a resolution time unless the SLA or owner confirms it.

## Diagnostic record

| Time | Check / command / portal path | Result | Interpretation | Analyst |
|---|---|---|---|---|
| | | | | |

Keep raw output only where it is necessary and safe. Redact secrets and personal data.

## Hypothesis and tests

- **Primary hypothesis:**
- **Alternative explanations:**
- **Evidence supporting the hypothesis:**
- **Evidence contradicting it:**
- **Tests performed:**
- **Tests not performed and why:**

## Resolution

- **Root cause:** confirmed / probable / unknown
- **Action performed:**
- **Who authorized the action:**
- **Change or escalation reference:**
- **Result:**

Do not label a suspected cause as confirmed.

## Verification

- **Independent post-fix check:**
- **Expected result:**
- **Actual result:**
- **User confirmation:**
- **Remaining limitations:**

## Escalation / handoff

- **Receiving team / owner:**
- **Reason for escalation:**
- **Impact and urgency:**
- **Evidence attached or referenced:**
- **Actions already performed:**
- **Actions deliberately not performed:**
- **Specific question or action requested:**

## Closure

- [ ] User received a clear update.
- [ ] Fix or next owner is documented.
- [ ] Verification evidence is recorded.
- [ ] Related incident/problem/change is linked where applicable.
- [ ] Sensitive data and credentials are not present.
- [ ] Known limitations are visible.
- [ ] Knowledge-base improvement considered.

**Closure note:**  
**Resolved at / time zone:**  
**Follow-up action / owner:**  

## Evidence status

Mark the exercise as one of:
- **Observed:** directly captured from an authorized environment.
- **Reproduced:** repeated in a controlled lab.
- **Simulated:** fictional tabletop exercise.
- **Proposed:** procedure design not yet executed.
- **Not tested:** outcome not verified.
