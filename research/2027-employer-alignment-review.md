# 2027 Employer Alignment Review — Poland IT Support & Security-Aware Operations

**Research snapshot:** 20 December 2026  
**Planning horizon:** Q1–Q4 2027  
**Primary target:** IT Support / Service Desk L1 with endpoint and identity-security capability  
**Secondary direction:** Security Operations / SOC L1, after additional hands-on log and SIEM practice

> This is a dated market snapshot, not a guarantee of future hiring demand. Job advertisements are a small sample, not a statistically representative survey of every Polish employer. Verify that each vacancy is still open before applying.

## 1. Executive conclusion

The strongest portfolio position is not "generic helpdesk" and not "junior penetration tester". It is:

**IT Support / Service Desk analyst who can troubleshoot endpoints, manage identity-related requests safely, document evidence, communicate with non-technical users, and perform first-line security triage within an approved runbook.**

This bridges the work already documented in the tickets directory with the new defensive security lab.

A live junior vacancy in Gliwice combines Windows 11, Microsoft 365, Active Directory, Intune, endpoint patching, Entra ID, MFA, first-line Microsoft Defender alert triage, asset records, and knowledge-base documentation. A separate Associate SOC Analyst vacancy in Kraków emphasizes phishing and other alert triage, initial investigation, ticket documentation, escalation, and incident-response support.

## 2. Market conditions entering 2027

A ManpowerGroup survey published on 8 December 2026 covered 38,261 employers in 42 countries. Its global Net Employment Outlook for Q1 2027 was 31%. The Poland IT-sector breakdown reported on 17 December 2026 was much more cautious: +2% net employment outlook, with 28% of employers planning to add staff, 26% planning reductions, 42% expecting no change, and 4% undecided.

The Poland report also quoted Experis' director as saying that junior roles represented about 5% of Just Join IT advertisements in the first half of 2026, compared with 56% senior roles. Treat that figure as a reported market observation from the cited article, not as a universal count of all Polish IT vacancies.

**Portfolio implication:** avoid a certificate-only profile. Make practical work easy to evaluate: reproducible troubleshooting, clean evidence, safe decisions, useful documentation, and clear escalation boundaries. Show that you can contribute to an operational team rather than merely recognize terminology.

Sources:
- [ManpowerGroup — Global Hiring Outlook for Q1 2027, 8 December 2026](https://www.manpowergroup.com/en/news-releases/news/global-hiring-optimism-grows-as-employers-look-ahead-to-2027)
- [CEO.com.pl — Poland IT hiring outlook for Q1 2027, 17 December 2026](https://ceo.com.pl/en/poland-it-hiring-outlook-q1-2027/)

## 3. Employer sample: what actual vacancies ask for

### A. Valiant TMS Polska — IT Service Desk Specialist, Gliwice

The listing was published on 11 December 2026 and showed an application window through 10 January 2027. It is labelled junior, but asks for at least one year of IT user-support and hardware-troubleshooting experience. It also asks for English at B1 or higher and an English CV.

Responsibilities and requirements include:
- Windows 11 and Microsoft 365 troubleshooting.
- Active Directory and Microsoft 365 in a company environment.
- Preparing laptops, workstations, and mobile devices.
- Microsoft Intune enrollment and routine patching.
- User onboarding/offboarding, Entra ID, and MFA.
- First-line triage of security alerts using a runbook and Microsoft Defender, with escalation to L3.
- Asset records, troubleshooting documentation, and knowledge-base procedures.

**Portfolio implication:** add a realistic endpoint-and-identity case, a Defender-style alert triage exercise using synthetic evidence, and a concise knowledge-base article. Do not claim production Intune or Defender experience unless you have actually used those systems in an authorized tenant.

Source: [The:Protocol — IT Service Desk Specialist, Valiant TMS Polska, Gliwice](https://theprotocol.it/szczegoly/praca/it-service-desk-specialist-gliwice-portowa-16-l,oferta,01000000-3008-0b5b-7168-08df57844058)

### B. Danaher — Associate SOC Analyst, Kraków

The advertised entry-level role focuses on:
- Monitoring and triaging phishing, malware, endpoint, identity, network, and other security alerts.
- Initial investigation and enrichment using available tools and playbooks.
- Clear ticket documentation and escalation to higher tiers.
- Supporting incident response and containment under guidance.
- Collaboration with internal stakeholders and continuous improvement of procedures.

Preferred experience includes SIEM/SOAR, EDR, email security, cloud security, network security, and threat intelligence platforms.

**Portfolio implication:** a phishing write-up should not stop at spotting a suspicious sender. It should show user-interaction scoping, evidence collection, impact assessment, related identity/endpoint checks, confidence, a handoff, and verification limits.

Source: [Danaher — Associate SOC Analyst, Kraków](https://danaher.wd1.myworkdayjobs.com/danaherjobs/job/Krakow-Poland/Associate-SOC-Analyst--f-m-d-_R1318093)

### C. Hays Poland — Service Desk Analyst role profile

The current Service Desk Analyst role profile highlights Windows 10/11, Microsoft 365, Active Directory and Entra ID, Intune, VPN/Wi-Fi/DNS/DHCP, ITSM tools such as ServiceNow or Freshservice, ITIL processes, SLAs, incident/request/problem/change handling, knowledge-base documentation, onboarding, and collaboration with infrastructure and security teams. The example profile asks for at least two years' experience, so it is a benchmark for progression rather than a claim that every item is mandatory for a first job.

**Portfolio implication:** show ticket lifecycle discipline, impact/urgency, a clear update to the user, a documented resolution, a verification step, and a reasoned escalation.

Source: [Hays Poland — Service Desk Analyst roles](https://www.hays.com/en-PL/job-search/service-desk-analyst-jobs)

## 4. Competency map inferred from the sample

| Competency | Employer signal | Portfolio evidence to build |
|---|---|---|
| Windows endpoint support | Windows 11, hardware, M365, device setup | Windows 11 troubleshooting cases and safe diagnostic PowerShell |
| Identity and access | AD, Entra ID, MFA, onboarding/offboarding | Account lifecycle, password-reset verification, least privilege, audit-log review |
| Endpoint operations | Intune, patching, inventory, Defender | Device-enrollment concept, patch compliance scenario, alert triage runbook |
| Networking | TCP/IP, DNS, DHCP, Wi-Fi, VPN | Reproducible connectivity decision tree and command output |
| Service operations | ITSM, tickets, SLAs, escalation, knowledge base | Consistent ticket template and simulated queue with priority and handoff |
| Security triage | Phishing, identity alerts, endpoint alerts, SIEM/EDR | Evidence-led case studies with scope, confidence, and authorized response boundaries |
| Communication | User support, English documentation, collaboration | Calm user-facing updates, concise technical notes, escalation summaries |
| Automation | PowerShell and repeatable administration | Read-only diagnostic scripts with safe output and documented limitations |

## 5. What the existing repository already demonstrates

Based on the current repository contents:
- Ubuntu/Linux: SSH, file permissions, systemd services, logs, local name resolution, port conflicts, service configuration, inode exhaustion, and process/CPU troubleshooting.
- Windows: file permissions and WSL-related troubleshooting.
- Microsoft Entra ID: password-reset audit evidence, least-privilege Helpdesk Administrator role assignment, session-revocation audit evidence, and role cleanup in a test tenant.
- Documentation: symptoms, diagnosis, root cause, actions, evidence, limitations, and verification where available.

These are stronger than course-completion claims because they are concrete artifacts. Keep them, but do not describe lab exercises as production employment experience.

## 6. Highest-value gaps to close

Prioritized for the primary Service Desk / IT Support target:

### Priority 0 — before applying widely
1. Windows 11 user-support cases: profile, update, disk, printer, application, network, and Event Viewer issues.
2. Microsoft 365 support scenarios: Outlook/Teams sign-in, mailbox or client configuration symptoms, license/access checks, and safe escalation.
3. Ticket operations: impact/urgency, priority, SLA awareness, status updates, user communication, handoff, and closure criteria.
4. PowerShell fundamentals: read-only host, service, network, disk, event-log, and process diagnostics.
5. Identity procedures: verify requester, least privilege, MFA recovery boundaries, audit evidence, and joiner/mover/leaver workflow.

### Priority 1 — strongest differentiators
1. Intune concepts and a clearly labelled lab or design exercise for enrollment, compliance, patch status, and device ownership.
2. Microsoft Defender-style first-line alert triage using synthetic or authorized lab evidence.
3. Email security: message headers, Message-ID, sender/reply-path checks, SPF/DKIM/DMARC interpretation, URL/attachment handling, and reporting.
4. Incident handoffs that distinguish observed facts, hypotheses, confidence, actions taken, and actions requiring authorization.

### Priority 2 — for a later SOC L1 move
1. Read-only sign-in and endpoint log investigation.
2. KQL fundamentals and a small Microsoft Sentinel or equivalent lab.
3. Alert enrichment, false-positive reasoning, incident timelines, and detection feedback.
4. A clear understanding of what L1 can do independently and what must be escalated.

## 7. Human factors: the differentiator, applied responsibly

NIST's human-centered cybersecurity work discusses psychological stressors, cognitive overload, decision fatigue, and the risk of mistakes when people are overloaded or multitasking. NIST also describes phishing difficulty as depending on both email characteristics and the recipient's context. A 2026 NIST study with Walmart's security research team examined 26 phishing cues among more than 50,000 employees; the simulated campaign recorded a 16.81% reporting rate and a 7.22% click rate. Those figures describe that specific study, not a universal benchmark or a score for judging individual employees.

Translate psychology into engineering controls:
- Use short checklists and structured intake fields to reduce memory load.
- Require independent identity verification before sensitive account actions.
- Provide a known reporting route and a clear escalation threshold.
- Use calm, non-blaming language so users report mistakes quickly.
- Avoid fear-only training and avoid describing a user as careless.
- Make the safe action the easiest action: report, preserve, verify, escalate.
- Measure useful outcomes such as report quality, time to triage, completeness of evidence, and correct escalation — not just course completion or click rates.

This is human-factors engineering, not a standalone neurobiology qualification and not a clinical assessment. The sampled job descriptions ask for analytical thinking, communication, user support, and procedure-following; they do not ask for neurobiology as a separate credential. Treat psychology as a practical differentiator in workflow design and user communication. Do not diagnose users, infer a person's mental state from one incident, or collect sensitive psychological or health information in this portfolio.

Sources:
- [NIST SP 1332 — Minding the Gaps in Human-Centered Cybersecurity (April 2025)](https://doi.org/10.6028/NIST.SP.1332)
- [NIST Human-Centered Cybersecurity — Phishing and the NIST Phish Scale](https://csrc.nist.gov/projects/human-centered-cybersecurity/research-areas/phishing)
- [NIST — Phish Out of Water: Large-Scale Study of Phishing Email Cues (3 June 2026)](https://www.nist.gov/publications/phish-out-water-large-scale-study-phishing-email-cues)

## 8. Standards and operational references

- [NIST NICE Framework — work roles, tasks, knowledge, and skills](https://www.nist.gov/itl/applied-cybersecurity/nice/nice-framework-resource-center/occupations-jobs-and-work-roles)
- [NIST NICE — Technical Support work role](https://www.nist.gov/itl/applied-cybersecurity/nice/nice-framework-work-role-videos)
- [Microsoft Learn — Phishing investigation playbook](https://learn.microsoft.com/en-us/security/zero-trust/security-operations-playbook-phishing)
- [MITRE ATT&CK — Phishing, T1566](https://attack.mitre.org/techniques/T1566/)

NIST NICE provides a common language for describing work roles and the knowledge and skills needed to perform them. This portfolio uses it as a competency map, not as a claim of formal certification.

## 9. Positioning for applications

Recommended headline:

**IT Support / Service Desk | Windows & Linux Troubleshooting | Entra ID & Identity Security | Phishing Triage | Human-Centered Support**

Use this only as a portfolio direction, not as a claim of mastery in every listed technology. In a CV, separate:
- **Demonstrated in own lab:** link to completed, reproducible tickets.
- **Simulated/tabletop:** explicitly labelled security scenarios.
- **Currently learning:** tools and workflows not yet exercised.
- **Not yet used in production:** Intune, Defender, ServiceNow, Sentinel, or other products unless there is actual authorized work experience.

The strongest application is honest, evidence-led, and tailored to the individual vacancy.

## 10. Review cadence

Recheck this snapshot at the end of each quarter in 2027. Replace expired vacancies, add new employer postings, and revise priorities only when several independent sources show a meaningful shift.
