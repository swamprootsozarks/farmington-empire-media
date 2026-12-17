# NXP SE052F with T-Deck / T-Beam Handheld

## Buy first
OM-SE052ARD development board, about $69. Do not start with bare HQFN20 chip.
Production chip SE052F about $3.52, FIPS 140-3 Level 3 Certificate #4679.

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


## Naming update Dec 17, 2026
Pocket Bastion FIPS Mini-HSM. AI proposes. Human holding FIPS mini-HSM approves. Policy gate executes. Order list: OM-SE052ARD dev board, YubiKey 5C NFC FIPS 140-3 comparison, T-Deck, T-Beam, I2C cables/logic analyzer; production SE052F soldered directly on custom PCB.
