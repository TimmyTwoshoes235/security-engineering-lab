# Security Engineering Lab

Splunk detection content, Terraform and Ansible automation, and STIG remediation.

## Splunk (`apps/`, `system/`, `users/`)
Config-only export of a Docker Splunk lab (Splunk 9.4 + Universal Forwarder).
Contains saved searches, alerts, dashboards and settings. No indexed data, keys, passwords or personal info.

Restore: copy each `apps/<app>/local` and `users/` folder into `/opt/splunk/etc/` of a fresh `splunk/splunk:9.4` container, then restart.


## 1. Terraform + Ansible (`terraform-ansible/`)
- Terraform creates two Linux containers with Docker and generates the Ansible inventory.
- Ansible applies a small baseline: audit user, login banner and `/etc/shadow` permissions.
- A second run reported `changed=0`, showing the playbook is safe to rerun.

```bash
terraform init && terraform apply
ansible-playbook -i inventory.ini harden.yml
terraform destroy
```

## 2. STIG scan and remediation (`stig/`)
Rocky Linux 9 container scanned with OpenSCAP, using the `stig` profile from
SCAP Security Guide (RHEL 9 content). `fix.yml` remediates selected findings.

| Scan | Pass | Fail | Not applicable | Not checked |
|---|---|---|---|---|
| `before.html` | 63 | 9 | 404 | 1 |
| `after.html` | 65 | 7 | 404 | 1 |
| `after2.html` | 67 | 5 | 404 | 1 |

The first fix missed both umask rules: it only matched `umask` at the start of a
line. The rescan caught it, and the corrected playbook passed them.

### Open findings
| Finding | Status |
|---|---|
| OS is not vendor supported | Exception: Rocky scanned with RHEL content |
| Multiple DNS servers | Exception: Docker manages `resolv.conf` |
| System cryptography policy | Deferred to a virtual machine |
| Root initialization file permissions | Open, fixable |
| `rootfiles` tmpfile.d configuration | Open, to be reviewed |

### Limits
This is not a certified STIG assessment. Most rules do not apply to a container,
which has no kernel or boot loader of its own.

## 3. STIG remediation on a VM
Rocky Linux 9 VM: failures reduced from 257 to 19. See [stig/vm-results.md](stig/vm-results.md).
