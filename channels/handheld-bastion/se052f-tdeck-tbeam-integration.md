# NXP SE052F with T-Deck / T-Beam Handheld

## Buy first
OM-SE052ARD development board, about $69. Do not start with bare HQFN20 chip.
Production chip SE052F about $3.52, FIPS 140-3 Level 3 Certificate #5139.

## Architecture
T-Deck ESP32-S3 = display, keyboard, LoRa, bitmap UI, untrusted transport.
SE052F = device private key, signing, PIN/policy objects, secure storage.
T-Beam = LoRa/GPS relay node, no approval key unless it also gets SE052F.
Policy gate verifies SE052F signature, nonce, expiry, plan hash, revocation, quorum, then mints short-lived cloud credentials.

## Wiring prototype
SE052F is I2C target. Host ESP32-S3 is I2C controller.
T-Deck I2C: SDA GPIO18, SCL GPIO8, shared touch/keyboard bus.
Connect OM-SE052ARD: 3V3 to 3V3, GND to GND, SDA to GPIO18, SCL to GPIO8, RST_N to spare GPIO or pull-up per dev-board schematic.
T-Deck Plus Grove connector is GPS, not free I2C. Tap internal I2C bus or use non-Plus Grove.
Use 3.3V only. Add/confirm I2C pull-ups, start 100 kHz, then 400 kHz. SE052F clock stretching disabled, practical max about 1 MHz.
T-Beam: use its exposed I2C SDA/SCL pins for its board revision, same 3V3/GND/SDA/SCL pattern. Verify revision pinout before wiring.

## Software
Use NXP EdgeLock SE05x Plug & Trust Middleware, nano package for constrained MCU.
Port host layer to ESP-IDF: I2C read/write, delay, mutex, RNG, logging.
Enable SCP03 host binding / bus encryption so another chip on I2C bus cannot impersonate host.
Provision: generate ECC P-256/P-384 key inside SE052F, export public key/cert only, register device serial + public key at policy gate, set PIN/auth object, lock provisioning.
Approval flow: gate sends packet hash + action code + nonce + expiry; T-Deck shows plain language; user PIN + Approve; SE052F signs hash; T-Deck/T-Beam sends signed packet by Wi-Fi/BLE/LoRa; gate verifies.

## Security rules
Private key never leaves SE052F. No cloud keys on T-Deck/T-Beam. Display is not trusted by itself: gate checks signed packet fields, user checks screen before PIN. Destructive actions require second confirmation naming resource. Revoke device cert at gate if lost. Signed firmware, secure boot, debug lock for production.

## Production board
Custom PCB: ESP32-S3, SX1262 LoRa, SE052F HQFN20, display/keyboard or buttons, battery, USB-C, NFC antenna optional, tamper switch, shield/can over SE052F, test points removed/locked.
Provision in trusted fixture, record serial/public key/certificate, seal case.


## SE052F capabilities built into Handheld Bastion
- **FIPS 140-3 Level 3 validated module, Certificate #5139:** the chip is the trust root. ESP32-S3 handles display, keyboard, LoRa, and transport; it never holds the approval private key.
- **On-chip key generation and storage:** ECC/RSA private keys are born inside SE052F and never exported. Only public key/certificate leaves during provisioning.
- **Sign/verify:** ECDSA approval signatures over packet hash + decision + nonce + expiry + counter. Policy gate verifies before execution.
- **Symmetric crypto and hashing:** AES and SHA support encrypted local CUI storage keys, manifest hashes, audit-chain checkpoints, and secure-message session keys. Bulk document encryption runs on ESP32-S3 using keys wrapped/unwrapped by SE052F.
- **PIN/policy objects:** Approve requires PIN/auth object and physical confirmation. Failed attempts lock out; destructive actions require second confirmation.
- **Secure storage:** device identity, certificates, counters, policy state, wrapped storage keys, and revocation state stay in SE052F objects, not ESP32 flash.
- **SCP03 encrypted host channel:** ESP32-S3 to SE052F I2C traffic is authenticated/encrypted so bus probing or another I2C device cannot impersonate the host.
- **Secure boot support:** SE052F verifies firmware image signature/hash before Handheld Bastion trusts an update; production also uses ESP32-S3 secure boot, flash encryption, and debug lock.
- **Tamper resistance:** physical Level 4 protections, shield/can over chip, tamper switch, sealed case, no exposed test points in production.
- **Audit signing:** SE052F signs audit-chain head/checkpoints and view/approve events. Corrections are new blocks; fork or missing checkpoint alarms.
- **Mesh rule:** T-Beam relays signed ciphertext/manifests only. A relay without SE052F cannot approve, decrypt CUI, or forge a signature.

## Naming update Dec 17, 2026
Pocket Bastion FIPS Mini-HSM. AI proposes. Human holding FIPS mini-HSM approves. Policy gate executes. Order list: OM-SE052ARD dev board, YubiKey 5C NFC FIPS 140-3 comparison, T-Deck, T-Beam, I2C cables/logic analyzer; production SE052F soldered directly on custom PCB.
