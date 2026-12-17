# IA — Identification and Authentication

CMMC Level 2 family mapped to NIST SP 800-171 3.5. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/ia/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  Keycloak, Vault/OpenBao, step-ca
  monitoring/                             mfa-coverage, key-age, break-glass-use
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
