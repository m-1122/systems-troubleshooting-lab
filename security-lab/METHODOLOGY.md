# Security Lab Methodology and Evidence Standard

The purpose of this lab is to demonstrate careful operational reasoning, not to make unverified claims about production experience.

## 1. Evidence labels

Every case must state which kind of work it contains:

| Label | Meaning |
|---|---|
| **Observed** | Captured directly from an authorized environment or supplied artifact |
| **Reproduced** | Recreated in a controlled lab with repeatable steps |
| **Simulated** | A tabletop scenario using invented evidence |
| **Proposed** | A runbook or design that has not been executed |
| **Not tested** | A check or outcome that was not verified |

Do not label synthetic evidence as observed. Do not describe a proposed control as deployed.

## 2. Required case structure

1. **Purpose and scope** — what question the exercise answers and what is out of scope.
2. **Environment** — system, tenant, tools, permissions, and whether the data is synthetic.
3. **Scenario or user report** — a factual starting point without assumptions.
4. **Evidence** — exact artifact, source, timestamp, and redactions.
5. **Analysis** — facts, interpretation, competing explanations, and uncertainty.
6. **Risk and impact** — affected account, device, user, service, or business process.
7. **Decision** — proceed, contain, decline pending verification, or escalate.
8. **Actions** — only actions actually performed; distinguish recommended actions from completed actions.
9. **Verification** — observable evidence that the result is correct.
10. **Limitations and next steps** — what was not available or tested.

## 3. Technical quality gates

Before publishing a technical case:
- Provide enough environment detail for another learner to understand the setup.
- Show the relevant command, portal path, query, or configuration.
- Include sanitized output or screenshots where useful.
- Explain why the evidence supports the conclusion.
- Include an independent verification step after remediation.
- State permission boundaries and when to escalate.
- Cite primary vendor or standards documentation for product-specific claims.
- Keep the main README concise and link to detailed evidence.

## 4. Security and privacy controls

- Use reserved example domains such as example.com, example.net, and example.org in fictional scenarios.
- Use test tenants and synthetic accounts for demonstrations.
- Never commit passwords, MFA codes, tokens, cookies, recovery codes, personal data, private email, or confidential employer information.
- Redact tenant IDs, object IDs, UPNs, device IDs, public IPs, internal hostnames, and any other identifying values when they are not required.
- Do not click suspicious links, execute untrusted attachments, collect credentials, or conduct social-engineering tests against real people.
- Use read-only investigation until an authorized playbook explicitly permits a containment action.
- Do not delete an email or alter a device before evidence preservation requirements are understood.

## 5. Human-factors quality gates

- Describe observable behavior and message tactics, not a user's personality or mental health.
- Do not blame a person for reporting a mistake.
- Consider context: urgency, workload, interruptions, role expectations, and available reporting tools.
- Prefer controls that reduce cognitive load: checklists, clear labels, trusted callback routes, and escalation thresholds.
- Do not infer neurological or clinical states from a click, a report, or a helpdesk conversation.
- Do not collect psychometric or health data for a portfolio exercise.

## 6. Case review scorecard

Use this before marking a case complete. The score is a self-review aid, not a formal certification.

| Dimension | Review question |
|---|---|
| Technical accuracy | Are commands, fields, and interpretations correct and sourced? |
| Evidence integrity | Can a reader distinguish observed, simulated, and untested material? |
| Safety | Are authorization, privacy, and containment limits clear? |
| Reasoning | Are facts separated from hypotheses and alternatives considered? |
| User impact | Is the user supported without blame or confusing instructions? |
| Operational quality | Are ownership, escalation, and closure criteria explicit? |
| Verification | Is there evidence that the stated outcome was achieved? |
| Reproducibility | Could another person repeat the lab exercise safely? |

A case is not complete merely because the document is long. It is complete when its evidence, decision, action, and verification are clear.
