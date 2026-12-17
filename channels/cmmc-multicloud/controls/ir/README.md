# IR — Incident Response

CMMC Level 2 family mapped to NIST SP 800-171 3.6. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/ir/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  TheHive, Cortex, Velociraptor, Wazuh
  monitoring/                             canary-trip, incident-timeline, containment-check
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
