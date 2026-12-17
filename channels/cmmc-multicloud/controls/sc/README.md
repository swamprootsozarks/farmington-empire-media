# SC — System and Communications Protection

CMMC Level 2 family mapped to NIST SP 800-171 3.13. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/sc/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  WireGuard, Coraza, Suricata, Zeek, cert-manager
  monitoring/                             tls-scan, egress-check, boundary-flow
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
