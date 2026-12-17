# MP — Media Protection

CMMC Level 2 family mapped to NIST SP 800-171 3.8. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/mp/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  restic, Borg, Velero
  monitoring/                             backup-success, restore-test, media-inventory
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
