# Second Service Aegis — MCP Company-Info Map for CMMC + SOC

Posted under Second Service Aegis, 2026-12-17. Read-only first; every write goes to Pocket Bastion FIPS Mini-HSM approval.

## The idea in one line
MCP servers are plugs into the systems a company already runs. Each plug can pull the facts CMMC and a SOC live on — assets, people, vendors, data flows, config, alerts, evidence — without a sister logging into ten consoles by hand.

## Map: source → company info → what it proves

| MCP source (verify per client stack) | Company info it can pull | CMMC / SOC payoff |
|---|---|---|
| Identity — Entra ID, Okta, Google Workspace | Users, admins, MFA status, dormant accounts, privileged access, terminations still active | AC / IA: who can reach CUI, least privilege, MFA evidence |
| Cloud — AWS, Azure, GCP, OCI | Accounts, assets, IAM, public storage, encryption, logging on/off, network rules, config drift | CM / SC: baseline, boundary, encryption; AU: logging actually on |
| EDR/XDR — e.g. CrowdStrike Falcon | Hosts, detections, identity risk, unprotected endpoints | SI / IR: flaw and malware defense, incident scope |
| SIEM — e.g. Microsoft Sentinel, Splunk, Google SecOps | Alerts, incidents, entities, log coverage gaps | AU / IR: audit review, incident timeline for assessor |
| Vulnerability / patch systems | Open vulns, patch age, scan coverage | RA / SI: risk assessment, flaw remediation POA&M |
| Code — GitHub | Repos, PR approvals, code scanning, secret scanning, dependencies | CM / SI: change control, no secrets in code |
| Tickets / docs — Jira, ServiceNow, Confluence, Drive | POA&M items, incidents, policies, SSP, access reviews, training records, change approvals | CA / AT / MP / PE evidence pack, assessor-ready |
| Backup systems | Backup success, restore tests, retention | SC / MP: recovery evidence, media protection |
| Vendor trust centers / subprocessor pages (MCP or browser) | Subprocessor list, what data each touches, where processed, SOC 2 / ISO / FedRAMP status + period, DPA, retention, AI training use, change notices | Vendor risk: every subprocessor that touches CUI is in scope; change notice = reassess |

## Subprocessor rule
Every external MCP server is itself a potential subprocessor. Before connecting one to a client:
1. Inventory it — vendor, data it can see, where that data is processed/stored.
2. Check its SOC 2 / ISO / FedRAMP status and period; get the DPA.
3. Scope it read-only, least privilege, one client tenant only.
4. Log every query — the MCP log is audit evidence (AU).
5. Watch its subprocessor change notices like any other vendor's.

## Guardrails (Pocket Bastion)
- Read-only MCP first. Pulling facts never changes the client.
- Any write — disable a user, isolate a host, change a cloud rule, close a ticket — stops at the T-Deck for human approval. No approval, no action.
- CUI stays in the client's boundary; Sisters see findings and evidence, not bulk CUI exports.
- Each client's MCP plugs are listed in their SSP system boundary — no shadow connectors.

## First-week intake checklist for a new client
1. Identity export: admins, MFA gaps, dormant/terminated accounts.
2. Asset + cloud account inventory, marked CUI / non-CUI.
3. Subprocessor list for every SaaS touching company data, with SOC 2 dates.
4. Data-flow sketch: CUI in, out, email, file shares, AI tools, backups.
5. Logging check: SIEM sources vs. asset list — what is silent?
6. Vuln/patch age report; EDR coverage vs. endpoint list.
7. Evidence pull: policies, SSP, POA&M, last access review, training records, restore test.
Output: gap list mapped to CMMC families, POA&M-ready, priced for remediation.

## Sales line
"We plug into what you already run, pull the facts an assessor will ask for, and a human approves every change on a device in her hand. Second service. First line of defense."
