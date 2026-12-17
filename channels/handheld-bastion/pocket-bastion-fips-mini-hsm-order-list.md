# Pocket Bastion FIPS Mini-HSM — Design and Order List

Name: Pocket Bastion FIPS Mini-HSM.
Line: AI proposes. Human holding FIPS mini-HSM approves. Policy gate executes.
Owner: Roots Holdings LLC. Company: Second Service Aegis. Team: Second Service Sisters of Faith.

## Design
T-Deck ESP32-S3 displays action, keyboard/PIN, LoRa/Wi-Fi/BLE transport.
NXP EdgeLock SE052F is mini-HSM: private key born inside chip, never leaves, signs approval hash after PIN/Approve.
T-Beam is LoRa/GPS relay, no approval key unless fitted with SE052F.
Policy gate verifies signature, nonce, expiry, Terraform plan/MCP hash, revocation, quorum, then mints short-lived task-scoped cloud credentials.
Production: SE052F soldered directly on custom Pocket Bastion PCB. No dev board, no YubiKey sticking out.

## Order now, prototype
1. OM-SE052ARD development board — about $69.
2. YubiKey 5C NFC FIPS 140-3 — $88, signing token comparison/backup.
3. LilyGO T-Deck / T-Deck Plus — already owned, confirm exact revision.
4. LilyGO T-Beam — already owned, confirm board revision/pinout.
5. female-female Dupont jumpers to tap I2C GPIO18/8, not Grove cable on T-Deck Plus, 3.3V logic analyzer, spare USB-C cables.
6. Soldering/rework station, multimeter, ESD mat/strap if not owned.

## Order production pilot
1. Custom PCB fabrication + assembly, JLCPCB/PCBWay, 5 prototype then 100 pilot.
2. ESP32-S3 module/chip, SX1262 LoRa, SE052F HQFN20 chips, display, keyboard/buttons, battery, USB-C, antenna, case, screws, labels/serials.
3. Provisioning fixture: trusted computer, device registry, public-key/certificate enrollment, PIN setup, test script.
4. Spare SE052F chips, spare boards, rework parts.
5. FCC/safety pre-test, pen test, security review before customer CUI claims.

## Do not claim yet
Not CMMC certified, not FIPS approved as whole Pocket Bastion, not FedRAMP. Claim: FIPS 140-3 validated SE052F mini-HSM module inside, Certificate #5139, CMMC-readiness architecture.
