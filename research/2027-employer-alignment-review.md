# 2027 Employer Alignment Review — Poland IT Support & Security-Aware Operations

**Research snapshot:** 20 December 2026  
**Planning horizon:** Q1–Q4 2027  
**Primary target:** Junior Linux Administrator / Linux Operations Support and IT Support / Service Desk L1  
**Differentiator:** Identity security, phishing triage, and human-centered support  
**Longer-term direction:** Security Operations / SOC L1 after further hands-on log and SIEM practice

> This is a dated market snapshot, not a guarantee of future hiring demand. Job advertisements are a small sample, not a statistically representative survey of every Polish employer. Verify that each vacancy is still open before applying.

## 1. Executive conclusion

The strongest portfolio position is not "generic helpdesk" and not "junior penetration tester". It is a practical support/operations profile with two entry routes:

**Route A — Junior Linux Administrator / Linux Operations Support:** Linux troubleshooting, services, logs, permissions, networking, basic scripting, monitoring mindset, documentation, and willingness to learn under senior supervision.

**Route B — IT Support / Service Desk L1:** Windows and Microsoft 365 support, identity requests, user communication, ticket lifecycle, documentation, and security-aware escalation.

The current Linux lab is especially relevant to a junior Linux role that explicitly accepts personal or project experience. Security remains a differentiator: it should strengthen the support profile, not distract from evidence of core technical operations.

## 2. Market conditions entering 2027

A ManpowerGroup survey published on 8 December 2026 covered 38,261 employers in 42 countries. Its global Net Employment Outlook for Q1 2027 was 31%. The Poland IT-sector breakdown reported on 17 December 2026 was much more cautious: +2% net employment outlook, with 28% of employers planning to add staff, 26% planning reductions, 42% expecting no change, and 4% undecided.

The Poland report also quoted Experis' director as saying that junior roles represented about 5% of Just Join IT advertisements in the first half of 2026, compared with 56% senior roles. Treat that figure as a reported market observation from the cited article, not as a universal count of all Polish IT vacancies.

**Portfolio implication:** avoid a certificate-only profile. Make practical work easy to evaluate: reproducible troubleshooting, clean evidence, safe decisions, useful documentation, and clear escalation boundaries. Show that you can contribute to an operational team rather than merely recognize terminology.

Sources:
- [ManpowerGroup — Global Hiring Outlook for Q1 2027, 8 December 2026](https://www.manpowergroup.com/en/news-releases/news/global-hiring-optimism-grows-as-employers-look-ahead-to-2027)
- [CEO.com.pl — Poland IT hiring outlook for Q1 2027, 17 December 2026](https://ceo.com.pl/en/poland-it-hiring-outlook-q1-2027/)

## 3. Employer sample: what actual vacancies ask for

### A. Wazdan — Junior Linux Administrator, Opole

The official Wazdan career page currently lists this as a full-time, on-site junior role in Opole, with B2B or contract-of-mandate forms. It asks for basic Linux administration experience and explicitly welcomes 1–2 years of internship, project, or private experience. It also names analytical problem-solving, basic ICT security knowledge, and willingness to cooperate during emergency situations.

The listed work split is unusually useful for portfolio planning:
- 40% call handling and first-line support.
- 30% support in design and documentation.
- 20% scripts and simple automation.
- 10% implementation of new solutions under senior supervision.

The employer describes a small team and direct support from experienced colleagues. The technology list includes Linux, Git, MySQL, Docker, Ansible, Nginx, HAProxy, Corosync/Pacemaker, Nagios, Cloudflare CDN, ELK, and Jira/Confluence.

**Portfolio fit:** existing tickets already demonstrate Linux SSH, permissions, systemd, logs, name resolution, port conflicts, filesystem capacity, and process troubleshooting. The next valuable evidence is backup/restore verification, basic monitoring, Git workflow, and one small Nginx or Docker lab. Ansible and MySQL should be marked as learning targets until tested. Ask the recruiter about emergency availability, on-call expectations, training, and the practical meaning of the contract options.

Source: [Wazdan — Junior Linux Administrator (official career page)](https://wazdan.com/kariera/junior-linux-administrator)

### B. Valiant TMS Polska — IT Service Desk Specialist, Gliwice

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

### C. Danaher — Associate SOC Analyst, Kraków

The advertised entry-level role focuses on:
- Monitoring and triaging phishing, malware, endpoint, identity, network, and other security alerts.
- Initial investigation and enrichment using available tools and playbooks.
- Clear ticket documentation and escalation to higher tiers.
- Supporting incident response and containment under guidance.
- Collaboration with internal stakeholders and continuous improvement of procedures.

Preferred experience includes SIEM/SOAR, EDR, email security, cloud security, network security, and threat intelligence platforms.

**Portfolio implication:** a phishing write-up should not stop at spotting a suspicious sender. It should show user-interaction scoping, evidence collection, impact assessment, related identity/endpoint checks, confidence, a handoff, and verification limits.

Source: [Danaher — Associate SOC Analyst, Kraków](https://danaher.wd1.myworkdayjobs.com/danaherjobs/job/Krakow-Poland/Associate-SOC-Analyst--f-m-d-_R1318093)

### D. Hays Poland — Service Desk Analyst role profile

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

Prioritized for the Junior Linux Operations and Service Desk entry routes:

### Priority 0 — before applying widely
1. Validate the draft Linux triage helper and publish sanitized command output from the Ubuntu lab.
2. Complete a backup-and-restore exercise with checksum and restore verification.
3. Build a monitoring exercise for disk usage, service availability, and CPU, with documented alert thresholds.
4. Build Windows 11 and Microsoft 365 user-support cases: profile, updates, disk, application sign-in, and safe escalation.
5. Demonstrate Git basics through a documented branch, commit, pull request, review, and rollback workflow.
6. Keep identity procedures strong: requester verification, least privilege, MFA recovery boundaries, audit evidence, and joiner/mover/leaver workflow.

### Priority 1 — role-specific technical breadth
1. Nginx in a local lab: virtual host, service status, logs, port binding, and one intentionally introduced configuration fault.
2. Docker basics: run a local container, inspect logs, port mappings, and restart behavior.
3. Ansible basics: automate a harmless configuration task in disposable VMs and document check mode.
4. MySQL basics: create a disposable database, back it up, restore it elsewhere, and verify the result.
5. Windows and Microsoft 365: Intune concepts, patch status, device ownership, and Defender-style first-line alert triage with synthetic or authorized evidence.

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

**Junior IT Support / Linux Operations | Linux & Windows Troubleshooting | System Services and Logs | Entra ID | Security-Aware User Support**

Use this only as a portfolio direction, not as a claim of mastery in every listed technology. In a CV, separate:
- **Demonstrated in own lab:** link to completed, reproducible tickets.
- **Simulated/tabletop:** explicitly labelled security scenarios.
- **Currently learning:** tools and workflows not yet exercised.
- **Not yet used in production:** Intune, Defender, ServiceNow, Sentinel, or other products unless there is actual authorized work experience.

The strongest application is honest, evidence-led, and tailored to the individual vacancy.

## 10. Review cadence

Recheck this snapshot at the end of each quarter in 2027. Replace expired vacancies, add new employer postings, and revise priorities only when several independent sources show a meaningful shift.
