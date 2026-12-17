# CM — Configuration Management

CMMC Level 2 family mapped to NIST SP 800-171 3.4. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/cm/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  Terraform/OpenTofu, Checkov, Trivy, OPA/Conftest, Ansible
  monitoring/                             terraform-drift, policy-gate, baseline-diff
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
