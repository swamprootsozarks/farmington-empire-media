# AC — Access Control

CMMC Level 2 family mapped to NIST SP 800-171 3.1. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/ac/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  Keycloak, OPA, Tailscale/Headscale, Pocket Bastion
  monitoring/                             iam-export, network-flow, dormant-admin
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
