# Priority and Escalation — Training Decision Aid

This is a generic practice aid, not an official ITIL priority matrix and not a substitute for an employer's SLA, impact definitions, or incident policy.

## 1. Assess impact

| Impact | Example |
|---|---|
| High | Many users or a business-critical service are unavailable; safety, regulated data, or major business operations may be affected |
| Medium | A team or important workflow is affected; a workaround may exist |
| Low | One user has a limited issue with a reasonable workaround |

## 2. Assess urgency

| Urgency | Example |
|---|---|
| High | Immediate business deadline, active security concern, or no workable alternative |
| Medium | Work is degraded and needs timely attention |
| Low | Routine request or issue with a safe workaround |

## 3. Illustrative priority guide

| Impact | Urgency | Suggested training priority |
|---|---|---|
| High | High | P1 — immediate escalation under policy |
| High | Medium / Low | P2 — rapid owner assignment |
| Medium | High | P2 — prompt triage |
| Medium | Medium | P3 — normal queue |
| Low | High | P3 — clarify business deadline |
| Low | Medium / Low | P4 — routine queue |

Actual priority must follow the organization's matrix. A security incident may have a separate escalation rule even when only one user reports it.

## 4. Escalate immediately when

- Credentials, MFA approvals, or session tokens may have been exposed.
- Malware may have executed or an attachment was opened.
- Multiple users or a privileged account may be affected.
- A business-critical service is unavailable.
- The required action exceeds the analyst's permissions.
- Evidence is at risk of being overwritten or destroyed.
- A data-protection, legal, safety, or regulatory process may apply.

## 5. Handoff quality

A useful handoff answers:
1. What happened and when?
2. Who or what is affected?
3. What is confirmed, suspected, and unknown?
4. What evidence was collected and where is it stored?
5. What actions were performed and by whom?
6. What action is requested from the receiving team?
7. Who owns the next update?

## 6. User communication

- Acknowledge the issue and the business impact.
- Use calm, plain language.
- Tell the user what to do now and what not to do.
- Give a realistic next-update point only when known.
- Do not blame the user for reporting a security mistake.
- Do not state that an incident is resolved until verification is complete.
