# Phishing Analysis

This section documents defensive review of suspicious email reports. The goal is to explain what the evidence supports, identify likely manipulation techniques, scope user impact, and define a safe helpdesk-to-security response.

## Cases

- [001 — Synthetic phishing email analysis](001-simulated-phishing-email-analysis.md): fictional email and header indicators; no live email or link was used.
- [002 — Enterprise phishing triage runbook](002-enterprise-phishing-triage-runbook.md): proposed intake, evidence preservation, impact scoping, identity/endpoint correlation, escalation, and closure workflow.

Use [CASE-TEMPLATE.md](CASE-TEMPLATE.md) when documenting a new completed analysis.

## Analysis checklist

1. **User report:** what did the user notice, what action did they take, and when?
2. **Sender and message:** display name, From, Reply-To, Return-Path, subject, Message-ID, and recipient context.
3. **Technical evidence:** full headers, receiving-system SPF/DKIM/DMARC results, URLs, attachments, and message-delivery evidence.
4. **User interaction:** opened, clicked, replied, submitted credentials, approved MFA, downloaded, or executed.
5. **Scope:** other recipients, variants, and related identity or endpoint events where authorized evidence exists.
6. **Assessment:** facts, hypotheses, confidence, contradictory evidence, and unknowns.
7. **Response:** preserve, inform, report, escalate, and perform only authorized actions.
8. **Verification:** confirm actual containment and recovery evidence before closure.

## Technical caution

- Authentication results are signals, not proof that a message is safe or malicious.
- Compare visible link text with its actual destination without opening it.
- Do not claim that only one user was affected unless recipient scope was checked.
- Do not claim remediation because a message was reported or deleted.
- Do not use the official NIST Phish Scale as a home-made verdict score. Its intended use is to assess human detection difficulty in awareness-training contexts and requires attention to recipient context.

## Safety

Use synthetic examples or sanitized, authorized samples. Never include functioning malicious URLs, live payloads, credentials, or personal data in this portfolio.
