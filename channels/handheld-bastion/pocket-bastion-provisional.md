# PROVISIONAL PATENT APPLICATION — DRAFT

**Status:** Draft only. Not filed. Attorney review required before filing.  
**Prepared:** December 17, 2026  
**Inventor:** Charles Paul McMillan [confirm legal name, residence, citizenship]  
**Co-inventors:** [confirm none / names]  
**Assignee/owner:** Roots Holdings LLC — Second Service Aegis and Pocket Bastion are part of Roots Holdings LLC (Paul, Dec 17, 2026)  
**Public disclosure noted:** Pocket Bastion pitch posted December 16, 2026; CMMC multi-cloud reference page December 17, 2026. Confirm every earlier disclosure, offer for sale, demo, and publication date.

## Title

Hardware-Bound Human Approval System for Agent-Proposed Multi-Cloud Privileged Actions Using Whitelisted Compact Action Codes, Policy-Gated Short-Lived Credentials, and Hash-Chained Evidence

Short name: **Pocket Bastion**

## Abstract

A system separates proposal, approval, and execution of privileged cloud actions. An automated agent or operator prepares a proposed action, such as a Terraform plan, network-rule change, temporary-access grant, secret rotation, or resource deletion, across one or more clouds including OCI, Azure, AWS, Google Cloud, and IBM Cloud. A policy gate converts the proposal into a signed approval packet containing a whitelisted compact action code, plain-language action description, target cloud/account/resource, risk, cost, requester, nonce, and expiry. A dedicated handheld approval device with no cloud credentials and no general-purpose browser/email applications displays the packet and requires physical possession plus PIN or biometric confirmation. Approval produces a device-signed authorization bound to the exact packet hash. The policy gate verifies signature, nonce, expiry, device revocation status, and policy, then issues a short-lived, task-scoped credential for only the approved action. Execution results and approval records are hash-chained into tamper-evident evidence suitable for CMMC/NIST SP 800-171 audit review. Rejection, timeout, replay, revoked device, or policy failure causes fail-closed denial while read-only monitoring may continue.

## Field of the Invention

Cloud security, privileged access management, human-in-the-loop authorization, AI-agent control, infrastructure as code, multi-cloud operations, compliance evidence, and dedicated hardware approval devices.

## Background and Problems

1. AI agents and automation can propose and execute cloud changes faster than humans can review them.
2. If an agent, laptop, browser session, email account, or long-lived cloud key is compromised, the attacker may both propose and approve damaging actions.
3. Conventional multifactor approval often occurs on the same general-purpose phone or laptop used for email, browsing, and cloud consoles, exposing approval to phishing and malware.
4. Cloud consoles permit free-form privileged actions that are difficult to whitelist, explain, and audit consistently across multiple clouds.
5. Terraform and similar tools produce plans, but plan approval is commonly a software click by the same identity/session that created the plan.
6. CMMC and NIST SP 800-171 environments require least privilege, authentication, audit accountability, configuration control, boundary protection, and integrity evidence. Existing logs often fail to bind a human approval to the exact action, policy, credential, and result.

## Summary of the Invention

The invention is a severed-control architecture with three separated roles:

- **Proposer:** human operator, AI agent, MCP tool, CI/CD system, or automation. It may read state and propose an action. It cannot approve or execute privileged writes alone.
- **Approver:** a dedicated handheld device, for example a T-Deck-class device in prototype form or production hardware with secure element. It holds a device signing key, no cloud keys, and only whitelisted approval functions.
- **Executor/policy gate:** a service that validates policy and approval, mints short-lived task-scoped credentials, executes or releases the exact approved action, and records evidence.

A compact whitelisted action code, preferably a 2-byte/four-nibble code, identifies action kind/category/item/modifier. The code is not the whole authorization. It is bound to a signed packet containing full target, parameters or parameter hash, risk, cost, expiry, nonce, requester, policy version, and plan hash. The handheld renders plain language from trusted templates keyed by the code, reducing the ability of a compromised proposer to hide the true action in free-form text.

## Brief Description of Drawings

- **FIG. 1:** System architecture: agent/MCP/Terraform proposer, policy gate, handheld approval device, credential minter, five cloud landing zones, evidence store, SOC.
- **FIG. 2:** Approval sequence: propose, policy check, packet creation, handheld display, PIN, signed approval, credential issuance, execution, evidence write.
- **FIG. 3:** Approval packet fields and hash/signature binding.
- **FIG. 4:** Compact action-code structure: kind, category, item, modifier/risk.
- **FIG. 5:** Handheld screen layouts: normal approval, destructive second confirmation, rejection/timeout, revoked device.
- **FIG. 6:** Fail-closed state machine.
- **FIG. 7:** Evidence chain linking proposal, policy decision, approval, credential, execution result, and monitor output.
- **FIG. 8:** Multi-cloud bastion deployment with per-cloud landing zones and read-only monitoring.
- **FIG. 9:** Lost-device revocation and read-only fallback.
- **FIG. 10:** Optional visor/T-Beam/LoRa relay embodiment.

Formal drawings to be prepared before filing or before nonprovisional conversion.

## Detailed Description

### 1. Dedicated approval device

The approval device is a handheld computer with display, input keys or touchscreen, secure storage for a device private key, and constrained firmware. Prototype embodiment: LilyGO T-Deck/ESP32-class device. Production embodiment: secure element, signed firmware, secure boot, encrypted transport, PIN lockout, tamper response, and FIPS-validated cryptography where required.

The device preferably has:
- no cloud access keys;
- no browser, email, app store, or general shell;
- no ability to enter arbitrary cloud commands;
- a registered device identity and revocable public key;
- PIN, password, biometric, physical button sequence, or combination;
- trusted display templates for whitelisted action codes;
- monotonic counter and/or secure clock support for replay resistance;
- optional LoRa, BLE, Wi-Fi, USB, NFC, or wired transport.

### 2. Compact whitelisted action code

In one embodiment, a 16-bit code contains four 4-bit nibbles:
- Kind;
- Category;
- Item;
- Modifier, including risk band.

One category is reserved for cloud approval. Initial items include deploy, change network rule, grant temporary access, rotate secret, and delete resource. Additional items may include open/close port, change identity policy, grant database access, change encryption key, disable logging, create administrator, modify backup retention, approve Terraform apply, approve MCP write tool, and emergency break-glass.

The code limits the universe of approvable actions. Unknown codes are rejected. The handheld displays text from its own trusted template table rather than trusting proposer-supplied description alone.

### 3. Approval packet

The policy gate creates a canonical packet containing at least:
- packet ID;
- compact action code;
- cloud provider;
- account/subscription/tenancy/project;
- resource identifier;
- action parameters or cryptographic hash of parameters;
- Terraform plan hash or MCP tool-call hash where applicable;
- plain-language summary fields;
- risk level and reason;
- estimated cost and cost delta;
- requester identity, agent identity, and source session;
- policy identifier/version and policy decision;
- nonce;
- issued time and expiry;
- required approval count/quorum;
- previous evidence hash.

The packet is hashed and signed by the policy gate. The handheld verifies the gate signature before display.

### 4. Human approval

The handheld displays action, cloud, account, resource, risk, cost, requester, and expiry in plain language. For destructive or high-risk actions, a second confirmation screen names the exact resource and consequence. The user enters PIN or biometric and presses Approve or Reject.

Approval creates a signature over the packet hash, device ID, user-authentication result, timestamp/counter, and decision. Rejection may also be signed for evidence. Timeout produces no authorization.

### 5. Policy gate and credential minting

The gate verifies:
- device certificate/public key and revocation status;
- approval signature;
- packet hash unchanged;
- nonce unused;
- expiry not passed;
- policy still satisfied;
- quorum satisfied;
- target and parameters match approved hash.

Only then does it mint or release a short-lived, task-scoped credential. Credential scope is limited by cloud, account, resource, action, and time. Examples include cloud STS/session tokens, OCI session tokens, Azure managed identity/PIM activation, Google service-account impersonation, IBM IAM token, database credential, or Terraform apply token.

The proposer never receives standing cloud keys. In one embodiment, the executor, not the proposer, receives the credential and performs the action.

### 6. Terraform embodiment

An agent or operator runs Terraform/OpenTofu plan. The plan file and JSON representation are hashed. Policy checks using OPA/Conftest, Checkov, Trivy, or similar tools evaluate public exposure, encryption, logging, identity, network, backup, and CMMC controls. The approval packet includes plan hash, resource changes, destructive changes, cost delta, and policy findings. Apply is blocked unless the handheld approves the exact plan hash. Any plan change invalidates approval.

### 7. MCP/agent embodiment

Model Context Protocol tools are divided into read-only and write-capable classes. Read-only MCP calls may proceed under normal authentication and logging. Write-capable MCP calls are intercepted, classified by compact action code, policy-checked, and sent for handheld approval. The MCP server is treated as a potential subprocessor and receives only scoped data/credentials needed for the approved task.

### 8. Multi-cloud bastion embodiment

Each cloud landing zone contains a bastion/control plane pattern for OCI, Azure, AWS, Google Cloud, and IBM Cloud. Monitoring tools such as Wazuh, Prowler, Steampipe, OpenSCAP, Trivy, Greenbone, MISP, and OpenCanary collect read-only evidence. Oracle Database or other databases sit behind the bastion with no public ingress. Privileged changes to any cloud require the same handheld approval protocol.

### 9. Evidence chain

Each event record includes hash of prior record and hashes of proposal, policy result, approval, credential issuance, execution result, and monitoring output. Records are exported to WORM/object-lock storage. Evidence can be organized by CMMC family/control subdirectory, including terraform, tools, monitoring, scripts, policy, evidence, and runbooks.

### 10. Fail-closed behavior

No approval, expired approval, replayed nonce, changed plan, revoked device, unknown action code, policy denial, or unavailable gate results in denial of privileged write. Read-only monitoring and alerting may continue. Lost device revocation causes privileged operations to pause or require replacement device/quorum recovery.

### 11. Quorum and delegation

High-risk actions may require two handheld approvals from different people/devices, separation of duties, or approval by a named role. Delegation is time-bound, action-bound, and recorded. Emergency break-glass requires stronger confirmation and generates immediate SOC alert and post-incident review.

### 12. Offline and LoRa embodiment

Approval packets may travel over LoRa/MeshCore/Meshtastic, BLE, or local network where internet is unavailable. Compact action code and packet hash fit low-bandwidth links. Full packet may be retrieved from gate or transmitted in fragments. Approval signature returns over the same or alternate path. A visor, T-Beam relay, or wearable may display/relay approval prompts, but signing remains on the registered approval device or secure element.

### 13. Anti-phishing and trusted display

The handheld does not render arbitrary HTML, links, or proposer text as instructions. It maps action code and structured fields to trusted templates, highlights destructive consequences, and displays target identifiers in a form resistant to homograph or truncation attacks. Mismatch between code template and packet parameters causes rejection.

### 14. Revocation and recovery

Device keys can be revoked centrally. Recovery requires identity proofing, new device enrollment, old-key revocation, and evidence record. Backup approvers and quorum prevent single-device loss from permanently blocking operations.

## Example Approval Flow

1. Agent proposes opening an OCI network rule.
2. Policy gate assigns action code for network-rule change/high risk.
3. Gate hashes rule parameters, checks policy, creates packet expiring in two minutes.
4. Handheld displays: “Open network rule — OCI prod — HIGH — new inbound path — $0 — expires 2:00 — requested by agent-7.”
5. User enters PIN and approves.
6. Device signs packet hash.
7. Gate verifies and issues five-minute credential scoped to that rule change.
8. Executor applies change.
9. Result, approval, policy, and monitor output are hash-chained to evidence.

## Informal Claims for Attorney Drafting

1. A system comprising a proposer interface, policy gate, dedicated handheld approval device, credential minter, and evidence store, wherein privileged cloud write actions are blocked unless the handheld signs an approval bound to an exact action packet.
2. The system of claim 1, wherein the packet contains a whitelisted compact action code and the handheld renders trusted plain-language text from the code.
3. The system of claim 1, wherein approval is bound to a Terraform/OpenTofu plan hash and any plan change invalidates approval.
4. The system of claim 1, wherein write-capable MCP tool calls are intercepted and require handheld approval while read-only calls proceed under logging.
5. The system of claim 1, wherein the credential is short-lived and scoped to one cloud, account, resource, action, and time window.
6. The system of claim 1, wherein the handheld contains no cloud credentials and no general-purpose browser/email applications.
7. The system of claim 1, wherein nonce, expiry, monotonic counter, and device revocation prevent replay and lost-device use.
8. The system of claim 1, wherein destructive actions require a second confirmation naming the resource.
9. The system of claim 1, wherein proposal, policy, approval, credential, execution, and monitoring records are hash-chained into WORM evidence.
10. The system of claim 1, wherein actions span OCI, Azure, AWS, Google Cloud, and IBM Cloud through a common approval protocol.
11. The system of claim 1, wherein approval packets or signatures travel over LoRa or mesh radio.
12. The system of claim 1, wherein quorum approval by multiple handheld devices is required based on risk.
13. A method of severing proposal, approval, and execution for AI-agent cloud operations.
14. A dedicated approval device configured to verify signed action packets, display trusted templates, authenticate a user, and sign approval/rejection decisions.
15. A non-transitory computer-readable medium storing instructions for the policy gate and credential minting method.

## Alternative Embodiments

- Approval device as smart card, security key with display, phone secure enclave with constrained app, wearable, visor, vehicle console, or fixed bastion terminal.
- Action code lengths other than 16 bits; dictionary-compressed action descriptions; bitmap/emoji/icon display.
- Approval for database, Kubernetes, identity, backup, physical access, industrial control, or financial transactions.
- Policy gate hosted per cloud, centrally, on-premises, or in confidential computing enclave.
- Evidence anchored to transparency log, blockchain, timestamp authority, or assessor portal.
- Voice readout of approval packet with spoken confirmation, provided signing remains hardware-bound.

## Filing Checklist

- Confirm inventor(s), ownership/assignment, entity status, micro/small entity eligibility.
- Confirm all public disclosures and dates; calendar 12-month US grace/nonprovisional deadline.
- Prepare formal drawings FIGS. 1–10.
- Add prototype photos/screenshots and test logs if available.
- Attorney prior-art search: hardware approval, transaction signing, privileged access, Terraform approval, AI-agent guardrails.
- Decide whether visor/bitmap/relay inventions are separate provisionals.
- File provisional through USPTO Patent Center; pay fee; save acknowledgment receipt and application number.
- Calendar nonprovisional/PCT decision well before 12 months.
- Separately handle Pocket Bastion trademark, domain, DBA/trade name, and copyright.

## Drafting Notes / Open Questions

- Who contributed what: Paul alone, Justin Mark, Arielle, Adjo, contractors?
- First conception/reduction-to-practice dates and records.
- Any sale/offer/demo before December 16, 2026?
- Production hardware choice and secure element.
- Exact packet format, signature algorithm, transport, and code table to include as appendix.
- Whether to claim CMMC evidence organization/control subdirectory structure or keep as trade secret/product feature.

## Appendix A — Data Storage, Key Structure, and Evidence Architecture

### A1. Storage layers

1. **Handheld device storage:** device identity, private signing key in secure element, trusted action-code dictionary, template table, policy/gate public keys, monotonic counter, revocation epoch, pending packet cache, signed decision queue. No cloud keys, no CUI payloads, no general files.
2. **Policy gate operational database:** tenants, users, devices, roles, policies, approval packets, decisions, credential issuance records, execution jobs, revocation list, dictionary versions. PostgreSQL or equivalent with row-level tenant isolation, encrypted volumes, point-in-time recovery.
3. **Evidence object store:** immutable/WORM bucket using S3 Object Lock compliance mode, OCI retention lock, Azure immutable blob, Google Bucket Lock, IBM immutable object storage, or MinIO Object Lock. Stores canonical packets, signatures, Terraform plans, policy results, execution logs, monitor outputs, screenshots, and assessor exports.
4. **Search/index layer:** OpenSearch/Wazuh index for SOC queries. Index is derivative; WORM object store is source of truth.
5. **Secrets/KMS layer:** cloud KMS/HSM, Vault/OpenBao, or step-ca for gate signing keys, TLS keys, database encryption keys, and short-lived credential minting. Secrets are referenced by ID/version, never stored in evidence.
6. **Backup layer:** encrypted backups of operational DB and configuration; evidence replicated to second account/region/cloud with object lock. Restore tests recorded as evidence.

### A2. Key hierarchy

```text
Root trust / organization CA (offline or HSM)
  -> Policy gate signing key (KMS/HSM, rotated)
  -> Device enrollment CA
       -> Handheld device key pair (private key never leaves secure element)
       -> User PIN/biometric unlocks signing, does not export key
  -> Evidence signing key (KMS/HSM)
  -> Data encryption keys per tenant/environment (envelope encryption)
       -> Database/object encryption
  -> Cloud credential minting identities per cloud/account
       -> Short-lived task-scoped session credentials only
```

Rules:
- Private device key is generated on-device where possible; only public key/certificate leaves device.
- PIN is verifier/lockout controlled by secure element; PIN itself is not stored in cloud database.
- Gate keys rotate with overlapping verification window; old public keys retained for evidence verification.
- Revocation list/epoch is signed by gate and checked before credential minting; handheld also stores minimum revocation epoch.
- Compromise of proposer/agent yields no signing key and no cloud key.
- Compromise of database yields encrypted data and public keys, not device private keys or cloud session secrets.
- Break-glass keys are split/quorum controlled, sealed, alarmed, and rotated after use.

### A3. Canonical packet and hashing

Packets use deterministic encoding, preferably CBOR or canonical JSON, with explicit schema version. Hash = SHA-256 or SHA-384 over canonical packet bytes. Signature algorithms: Ed25519 for prototype; ECDSA P-256/P-384 or RSA-PSS where FIPS-validated modules are required. Each approval signs packet hash + decision + device ID + counter + timestamp. Each evidence record contains previous record hash, forming a hash chain; periodic Merkle root is signed and anchored to WORM storage/timestamp authority.

### A4. Core data tables / objects

- `tenants(id, name, cmmc_scope, retention_years, kms_key_ref)`
- `users(id, tenant_id, name, role, status, mfa_ref)`
- `devices(id, tenant_id, user_id, public_key, cert_serial, firmware_version, dictionary_version, status, revocation_epoch, last_counter)`
- `policies(id, version, hash, rules_ref, effective_at)`
- `action_codes(code, kind, category, item, modifier, template, risk_band, dictionary_version)`
- `proposals(id, tenant_id, requester, agent_id, source, cloud, account, resource, action_code, parameter_hash, plan_hash, cost_delta, risk, created_at)`
- `approval_packets(id, proposal_id, canonical_bytes_ref, packet_hash, nonce, expires_at, quorum_required, policy_id, prev_evidence_hash, gate_signature)`
- `decisions(id, packet_id, device_id, user_id, decision, counter, signed_at, signature)`
- `credential_issuances(id, packet_id, cloud, account, scope_hash, issued_at, expires_at, credential_ref_not_secret)`
- `executions(id, packet_id, executor, started_at, finished_at, result, log_ref, result_hash)`
- `evidence_records(seq, tenant_id, type, object_ref, object_hash, prev_hash, record_hash, signer, created_at)`
- `monitor_outputs(id, control_family, tool, cloud, run_at, output_ref, output_hash, findings_count)`
- `revocations(id, device_or_key_id, reason, epoch, signed_at, signer)`
- `dictionary_releases(version, hash, signer, effective_at, supersedes)`

### A5. Object storage path structure

```text
evidence/
  tenant=<tenant-id>/
    year=2026/month=12/day=17/
      packet=<packet-id>/
        packet.cbor
        packet.sha256
        gate-signature.bin
        decision-<device-id>.bin
        terraform-plan.json
        policy-result.json
        execution-log.txt
        monitor-output.json
        manifest.json
        SHA256SUMS
    controls/
      ac/ at/ au/ ca/ cm/ ia/ ir/ ma/ mp/ ps/ pe/ ra/ sc/ si/
        terraform/{oci,azure,aws,google,ibm}/
        tools/
        monitoring/
        scripts/
        policy/
        evidence/
        runbooks/
    merkle/
      2026-12-17-root.json
      2026-12-17-root.sig
```

Manifest lists every object, hash, size, media type, retention lock expiry, control mapping, and signer. Assessor export is generated from manifest without altering originals.

### A6. Encryption and CUI handling

- TLS 1.3 or WireGuard/Tailscale transport; mutual TLS between gate, executor, and bastions.
- Envelope encryption at rest; per-tenant data keys wrapped by KMS/HSM master keys.
- Field-level encryption for sensitive identifiers where needed.
- CUI is minimized: handheld receives action metadata, not CUI content. Evidence stores hashes and redacted logs where full payload is not required.
- Key access is logged; KMS decrypt/sign operations become evidence records.
- Retention and legal hold override deletion; cryptographic erasure only where retention policy permits.

### A7. Dictionary / bitmap storage

Action-code dictionary is versioned, signed, and hash-checked before use. Handheld refuses unknown dictionary version or hash mismatch. Dictionary updates require gate signature and, for high-risk category changes, handheld approval by administrator. Old dictionary versions are retained so historical approvals remain interpretable.

### A8. Offline queue and synchronization

Handheld and gate maintain append-only queues with sequence numbers and hashes. Offline decisions sync when connectivity returns; gate rejects expired/replayed packets even if decision was made offline. Clock drift is bounded by gate time, device counter, and expiry windows. LoRa transport carries code, packet hash, nonce, and signature fragments; full packet can be fetched later for evidence.

### A9. Recovery

- Lost handheld: revoke device, enroll replacement, preserve old public key for historical verification.
- Gate database loss: rebuild index from WORM evidence manifests; operational state restored from encrypted backup.
- KMS key compromise: rotate wrapping/signing keys, rewrap data keys, revoke affected credentials, record incident evidence.
- Cloud account compromise: revoke minting identity, rotate cloud keys, keep evidence in separate account/cloud.


## Naming update Dec 17, 2026
Pocket Bastion FIPS Mini-HSM. AI proposes. Human holding FIPS mini-HSM approves. Policy gate executes. Order list: OM-SE052ARD dev board, YubiKey 5C NFC FIPS 140-3 comparison, T-Deck, T-Beam, I2C cables/logic analyzer; production SE052F soldered directly on custom PCB.
