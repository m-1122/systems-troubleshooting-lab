# Phishing Analysis

This section documents defensive review of suspicious email reports. The goal is to explain what the evidence supports, identify likely manipulation techniques, and define a safe helpdesk response.

## Analysis checklist

1. **User report**
   - What did the user notice?
   - Did they click a link, open an attachment, reply, or enter credentials?
   - When did it happen? Record time and time zone.

2. **Sender and message**
   - Display name versus actual sender address.
   - `From`, `Reply-To`, and `Return-Path` consistency.
   - Unexpected language, urgency, authority claims, payment or password requests.
   - Unexpected attachments or links.

3. **Technical evidence**
   - Review the full headers when available.
   - Record SPF, DKIM, and DMARC results as reported by the receiving system.
   - Compare the visible link text with its actual destination without opening it.
   - Inspect domain spelling, lookalike characters, subdomains, and redirect indicators.
   - Treat authentication results as signals, not proof that a message is safe.

4. **Assessment**
   - Separate observed facts from indicators and assumptions.
   - State confidence and remaining uncertainty.
   - Do not label a message malicious solely because one indicator looks unusual.

5. **Helpdesk response**
   - Preserve the message and relevant headers according to organizational procedure.
   - Advise the user not to interact further.
   - Escalate to the security team using the approved reporting route.
   - If credentials may have been entered, follow the organization's account-compromise procedure; do not improvise resets or token revocation outside authorization.

## Case template

Use [the case template](CASE-TEMPLATE.md) when documenting a completed analysis.

## Safety

Use synthetic examples or sanitized, authorized samples. Never include functioning malicious URLs, live payloads, credentials, or personal data in this portfolio.
