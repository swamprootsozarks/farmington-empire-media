# SI — System and Information Integrity

CMMC Level 2 family mapped to NIST SP 800-171 3.14. Clouds: OCI, Azure, AWS, Google, IBM.

## Deployment subdirectory

```text
controls/si/
  terraform/{oci,azure,aws,google,ibm}/  landing-zone modules per cloud
  tools/                                  Wazuh, ClamAV, YARA, Sigma, Velociraptor, OpenCanary
  monitoring/                             patch-age, malware-alert, canary-trip
  scripts/                                collect-evidence.sh, monitor.sh
  policy/                                 OPA/Conftest gate rules
  evidence/                               dated outputs, hashes, WORM export
  runbooks/                               operate, alert, incident, assessor walkthrough
```

Rule: read-only collection first. Any write/remediation requires approved Terraform plan + Pocket Bastion approval.
