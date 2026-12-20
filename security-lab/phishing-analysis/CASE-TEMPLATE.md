# Case [ID]: [Short title]

**Status:** Planned / In progress / Completed  
**Environment:** Synthetic example / Authorized lab / Sanitized sample  
**Date:** YYYY-MM-DD  
**Role:** Defensive analysis / Helpdesk L1 / Escalated  

## Scenario

Describe what the user reported. State whether this is synthetic, a lab exercise, or an authorized sanitized sample.

## User impact and initial questions

- Did the user only receive the message?
- Did they click a link, open an attachment, reply, or submit credentials?
- Was MFA approved unexpectedly?
- When did the action occur?

Do not infer user actions that have not been confirmed.

## Evidence collected

| Artifact | Observation | Source | Confidence |
|---|---|---|---|
| Sender | | | |
| Reply-To | | | |
| Subject | | | |
| Received time | | | |
| URL / domain | | | |
| Attachment | | | |
| Authentication results | | | |

Remove personal data and replace real addresses, identifiers, and domains with safe placeholders before publishing.

## Technical analysis

### Sender and domain

Document the relationship between the display name, sender address, reply address, and sending infrastructure where available.

### Email authentication

| Control | Result as observed | Interpretation / limitation |
|---|---|---|
| SPF | | |
| DKIM | | |
| DMARC | | |

Do not treat a pass result as proof that the content is trustworthy.

### URLs and attachments

Describe safe, passive inspection only. Do not visit suspicious destinations or execute attachments on a normal workstation.

## Social engineering indicators

| Indicator | Evidence in the message | Possible effect on the recipient |
|---|---|---|
| Urgency / time pressure | | |
| Authority / impersonation | | |
| Fear / threat | | |
| Familiarity / trust | | |
| Curiosity / reward | | |

Distinguish a visible persuasion cue from a claim about the sender's intent.

## Assessment

**Disposition:** Benign / Suspicious / Likely phishing / Inconclusive  
**Confidence:** Low / Medium / High  

Summarize what the evidence supports, what remains unknown, and why.

## Helpdesk response

1. Give the user calm, non-blaming instructions.
2. Ask whether they clicked, opened, replied, or entered credentials.
3. Preserve the message and headers according to policy.
4. Escalate through the approved security process.
5. Follow the organization's account-compromise playbook when credentials or sessions may be affected.

## Verification

Record the checks actually completed and their results. Do not claim containment or remediation without evidence.

## Lessons learned

- 
- 

## Limitations

- 
- 

## Privacy and safety check

- [ ] No real credentials, tokens, or personal data.
- [ ] No live malicious URLs or payloads.
- [ ] Scenario and evidence source are clearly identified.
- [ ] Untested actions are marked as not tested.
