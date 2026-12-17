# Bitmap Avatar Mesh Protocol — Provisional Patent Draft

Status: Draft only. Not filed. Attorney review required.
Inventor: Charles Paul McMillan [confirm co-inventors]
Owner/assignee: Roots Holdings LLC
Date prepared: December 17, 2026

## Title
Compact Bitmap Code Communication Protocol with Versioned Dictionary Expansion, Avatar Speech Rendering, Signed Device-Bound Messages, and Hash-Chained Audit Timeline over Mesh Radio Transports

## Abstract
A communication protocol transmits compact bitmap codes, preferably two bytes with four 4-bit fields for kind, category, item, and modifier, over LoRa mesh transports including MeshCore or Meshtastic, BLE, or other low-bandwidth links. Each code expands through a signed, versioned, hash-checked dictionary into a word, sentence, paragraph, command, status, or avatar speech act. The receiving handheld, visor, relay station, or avatar speaks the expansion in a selected voice and displays the text with moving word highlight. Speech input can be converted on-device to text, mapped to bitmap codes or dictionary pointers, transmitted with minimal airtime, and rendered as avatar voice at the receiver. Messages are bound to device keys, role-scoped categories, sequence numbers, timestamps, and previous-message hashes, forming a tamper-evident audit timeline suitable for team operations and CMMC evidence.

## Problem
LoRa mesh links have low bandwidth, duty-cycle limits, and high latency. Raw voice and free text waste airtime. General chat applications do not provide deterministic expansion, avatar rendering, role-scoped command categories, dictionary integrity, or audit evidence. Existing transports such as MeshCore and Meshtastic move packets; they do not by themselves provide Paul's bitmap dictionary, avatar speech layer, CMMC category controls, or hash-chained operational timeline.

## Summary
The invention is a transport-agnostic protocol layer above MeshCore, Meshtastic, LoRa, BLE, Wi-Fi, or internet relay. It does not claim those transports themselves. A sender selects or speaks a phrase. The device maps it to a compact code or dictionary pointer sequence. The packet carries code, dictionary version/hash identifier, sender/device identity, sequence, timestamp or counter, role/category authorization, optional parameters, signature or authentication tag, and previous hash. The receiver verifies dictionary version, signature, role scope, replay state, and hash chain before expanding and speaking.

## Code Structure
- Kind nibble: word, sentence, paragraph, command, status, question, emergency, system, media, approval, location, medical, logistics, or extension.
- Category nibble: sixteen-branch graph such as emergency, medical, people, places, status, logistics, food, transport, money, weather, work, home, machines, time, feelings, system.
- Item nibble: sixteen items per category.
- Modifier nibble: urgency, risk, tense, polarity, quantity band, approval state, or other modifier.
- Extension packets carry dictionary pointers for exact words, names, numbers, coordinates, or parameters not in the 1,024-code base set.

## Dictionary
The dictionary is persistent, versioned, signed, and hash-checked. Devices refuse expansion on dictionary mismatch. Updates are configuration changes with version, signer, effective date, and superseded version retained for historical decoding. Dictionary entries may include text, avatar speech script, icon/bitmap, category permissions, CMMC control mapping, and media reference.

## Avatar Rendering
Receiver avatar speaks expansion, displays all words, highlights current spoken word in orange, auto-scrolls to keep sentence in view, and can show sender avatar, station, urgency color, and map/location. Tables and code blocks may be displayed without being read aloud.

## Speech-to-Bitmap
Push-to-talk speech is transcribed offline, for example with Vosk on Pi Zero 2W, normalized, matched to dictionary phrases/codes, and transmitted as compact codes. Unmatched exact words use persistent dictionary pointers or compressed text fallback. This avoids raw voice airtime and works without phone power or internet.

## Security and CMMC Layer
- Role-scoped categories: a handheld cannot send or receive commands outside granted categories.
- Signed codes bound to device key.
- MeshCore encryption or equivalent transport encryption; dictionary treated as controlled material inside boundary.
- Hash-chained timeline as audit evidence.
- Dictionary hash checked before use; mismatch refuses expansion.
- Versioned dictionary releases as configuration management.
- SOS/emergency as first-class code with GPS, recording, and alert escalation.
- Lost handheld equals revoked key.
- Pocket Bastion approval category for privileged cloud actions.

## Data Storage and Keys
Device stores private key in secure element where available, dictionary, templates, counters, pending queue, and recent timeline. Relay/gate stores public keys, roles, dictionary releases, message blocks, evidence manifests, and revocation epochs. Evidence objects are hash-addressed and may be stored in WORM object storage. Each block contains station/team, sequence, previous hash, timestamp, sender, code/expansion hash, dictionary version, and signature.

## Informal Claims
1. A mesh communication system transmitting compact multi-field bitmap codes that expand through a signed versioned dictionary into avatar-spoken phrases.
2. The system where speech is transcribed offline, mapped to bitmap codes, transmitted over LoRa, and rendered as avatar voice.
3. The system where dictionary hash mismatch prevents expansion.
4. The system where categories are role-scoped and device-signed.
5. The system where messages form a hash-chained audit timeline.
6. The system operating above MeshCore, Meshtastic, BLE, Wi-Fi, or internet relay without requiring raw voice.
7. The system displaying all words with moving current-word highlight synchronized to avatar speech.
8. The system including emergency/SOS, CMMC approval, logistics, medical, and machine-control categories.
9. A handheld, visor, or relay station configured to send, receive, verify, expand, display, and speak bitmap codes.
10. A method of dictionary update, revocation, replay prevention, and historical decoding.

## Filing Notes
Confirm inventors, first disclosure dates, prior public bitmap page/station posts, open-source license obligations, and whether visor hardware is separate provisional. Do not publish new enabling dictionary details until filing decision.
