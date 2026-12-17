# Pocket Bastion Certification Checklist

There is no single Pocket Bastion certificate. Certification is a stack.

## 1. Company: CMMC Level 2
Needed if Roots Holdings / Second Service Aegis handles CUI for DoD contracts.
- Define CUI boundary: people, devices, clouds, Pocket Bastion gate, evidence store, subprocessors.
- Implement all 110 NIST SP 800-171 Rev. 2 requirements in 14 families.
- System Security Plan (SSP), asset inventory, network/data-flow diagrams, policies/procedures.
- Evidence for every requirement: configs, logs, tickets, training, scans, access reviews.
- POA&M for gaps, with owners/dates; some requirements cannot be deferred.
- SPRS score, senior official affirmation.
- Current route checked Dec 17, 2026: Level 2 Self is required in solicitations; Level 2 C3PAO Phase 2 suspended July 13, 2026. Verify contract clause before paying C3PAO.
- DoD small-business estimate: about $37,196 over 3 years self-assessment; about $104,670 C3PAO route.

## 2. Product crypto: FIPS 140-3 validated module
Needed when CUI cryptography must use FIPS-validated modules.
- Do not certify stock T-Deck/ESP32 as FIPS. Use a FIPS 140-3 validated secure element/HSM/smart-card module inside Pocket Bastion, or validate own module through CMVP.
- Approved algorithms only, CAVP algorithm certificates, entropy source validation, security policy, finite state model, self-tests, key generation/storage/zeroization, tamper evidence/response, signed firmware, lifecycle assurance.
- Own CMVP validation: accredited CST lab, 9-18+ months, tens of thousands to over $100,000.
- Shortcut: buy validated module, keep crypto boundary inside it, cite certificate number/version.

## 3. Product security engineering
- Secure boot, signed firmware/updates, rollback protection, debug ports disabled/locked.
- Device identity certificate, per-device key in secure element, revocation, lost-device process.
- PIN/biometric unlock, lockout, anti-phishing trusted display, destructive-action second confirmation.
- Encrypted transport, replay protection, nonce/expiry, policy gate fail-closed.
- SBOM, dependency scanning, signed releases, vulnerability disclosure/patching SLA.
- Penetration test, hardware tamper/side-channel review, fuzzing of bitmap/action parser.
- Manufacturing: trusted provisioning, serial registry, chain of custody, counterfeit controls.

## 4. Cloud/service certifications customers may ask
- SOC 2 Type II for Second Service Aegis service operations.
- ISO/IEC 27001 if enterprise/international customers ask.
- FedRAMP only if selling cloud service directly to federal agencies; heavy, later.
- StateRAMP / GovRAMP if state/local government cloud.
- Section 508 accessibility, privacy, data residency, subprocessor list.

## 5. Hardware/radio/safety certifications
- FCC Part 15 for radio device; use pre-certified radio module where possible.
- UL/IEC 62368-1 electrical safety, battery UN38.3, IEC 62133, RoHS/REACH, Prop 65.
- IP rating, drop/temperature testing if field/rugged claims are made.

## 6. Business certifications, separate from product
- SDVOSB/VOSB through SBA VetCert: Arielle 51%+ ownership/control, veteran/disability documents, operating agreement, tax/bank/control evidence.
- WOSB/EDWOSB, HUBZone, 8(a) only if eligible.
- SAM.gov registration, UEI, CAGE, NAICS, reps/certs for federal contracting.

## 7. Evidence package to build now
- Architecture + boundary diagrams, data-flow/subprocessor map.
- SSP + 110-control evidence index mapped to CMMC families.
- Threat model, crypto design, key lifecycle, incident response plan.
- Test reports: functional, security, pen test, fuzz, recovery, revocation.
- Policies: access, change, vulnerability, backup, personnel, training, media, physical.
- Customer packet: CMMC status letter, FIPS module certificate, SOC 2 roadmap, SBOM summary, pen-test summary.

## Honest claim today
Pocket Bastion is CMMC-readiness architecture / training reference. Not CMMC certified, not FIPS approved, not FedRAMP authorized, until each certificate/assessment is actually issued.


## Naming update Dec 17, 2026
Pocket Bastion FIPS Mini-HSM. AI proposes. Human holding FIPS mini-HSM approves. Policy gate executes. Order list: OM-SE052ARD dev board, YubiKey 5C NFC FIPS 140-3 comparison, T-Deck, T-Beam, I2C cables/logic analyzer; production SE052F soldered directly on custom PCB.
