# Audit Lock Chain Storage Design

Pocket Bastion FIPS Mini-HSM audit data: local-first, hash-chained, 3 copies, age to archive.

## Copies
1. Pocket Bastion device: append-only local storage, hash chain, SE052F signs chain head.
2. Browser/app IndexedDB: encrypted audit blocks, indexes by time, actor, cloud, resource, approval hash.
3. Relay/policy gate server: websocket replication, WORM/object-lock archive copy.

## Lock chain
Each audit block: previous hash, timestamp, actor, AI agent, action, Terraform/MCP plan hash, Pocket Bastion signature, policy decision, cloud result, block hash.
No edit/delete: corrections are new blocks referencing old block. Chain head signed by SE052F and server HSM/KMS.
Websockets sync blocks device <-> browser IndexedDB <-> relay. Offline queue, replay protection by nonce + chain height. Conflict = fork alarm, never silent merge.

## Aging/archive
Hot: 0-90 days IndexedDB + device + relay.
Warm: 90 days-2 years compressed encrypted object storage, index retained.
Archive: after 2 years or customer policy, WORM/object-lock cold storage, legal hold overrides deletion.
Retention by CMMC/customer contract; crypto-shred keys only after retention + legal hold clear.
