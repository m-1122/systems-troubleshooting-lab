# Human Factors and Cognitive Ergonomics in IT Support

This section applies psychology and human-factors engineering to helpdesk and security operations. The goal is to make safe behavior easier under pressure — not to diagnose, profile, or blame employees.

## Why this matters

NIST SP 1332 discusses psychological stressors, cognitive overload, decision fatigue, and the possibility of more errors when tasks require sustained attention, multitasking, and high working-memory demand. NIST's phishing research also emphasizes that detection difficulty depends on both message characteristics and recipient context.

These findings should be translated into process and interface design, not used to make assumptions about an individual user's brain, motives, or health.

## Design principles for a helpdesk workflow

| Human-factor risk | Engineering control | Helpdesk example |
|---|---|---|
| Time pressure | A mandatory pause before sensitive actions | Do not reset a password until identity is verified |
| Working-memory load | Short checklist and structured ticket fields | Record sender, Message-ID, receipt time, user action, and scope |
| Authority pressure | Independent approval and callback route | Verify a manager's request through a trusted directory |
| Repeated interruptions | Clear priority and handoff rules | Keep one incident owner and record the next action |
| Fear of blame | Non-punitive reporting language | Thank the user for reporting a click quickly |
| Security fatigue | Short, role-specific guidance | Tell the user exactly where and how to report a suspicious message |
| Ambiguous responsibility | Explicit L1/L2/SOC boundaries | Preserve evidence and escalate rather than improvise containment |

## Human-factors analysis template

For each scenario, record:
- The observable cue or interaction.
- The work context (time pressure, interruptions, role, channel).
- The decision the user or analyst had to make.
- The control that should make the safe decision easier.
- The communication that supports the user.
- The outcome metric that could be measured in an authorized exercise.

Do not infer a person's mental state from one action. Do not use clinical labels or psychometric assessments in this lab.

## Useful outcome measures for an authorized simulation

- Time from report to initial triage.
- Completeness of the evidence captured.
- Whether the user knows the next safe action.
- Whether the analyst selected the correct escalation route.
- Whether verification and closure criteria were recorded.
- Whether the exercise revealed a confusing process or missing control.

These measures are proposals until a controlled exercise has actually collected data. Do not invent results.

## References

- [NIST SP 1332 — Minding the Gaps in Human-Centered Cybersecurity](https://doi.org/10.6028/NIST.SP.1332)
- [NIST Human-Centered Cybersecurity — Phishing](https://csrc.nist.gov/projects/human-centered-cybersecurity/research-areas/phishing)
- [NIST Phish Scale User Guide](https://www.nist.gov/publications/nist-phish-scale-user-guide)
