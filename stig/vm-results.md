# Rocky Linux 9 VM: STIG remediation results

Scanned with OpenSCAP using the `stig` profile from SCAP Security Guide (RHEL 9 content).
Remediated with `oscap xccdf eval --remediate`, rebooted, then rescanned.

| Scan | Pass | Fail | Not applicable | Not checked |
|---|---|---|---|---|
| Baseline | 166 | 257 | 44 | 10 |
| After remediation and reboot | 408 | 19 | 40 | 10 |

## Remaining 19 failures
| Reason | Rules |
|---|---|
| Separate partitions must be set up at install | `partition_for_home`, `partition_for_tmp`, `partition_for_var`, `partition_for_var_log`, `partition_for_var_log_audit`, `partition_for_var_tmp` |
| Boot loader secret and username to be chosen | `grub2_password`, `grub2_admin_username` |
| FIPS mode needs separate enablement and testing | `sysctl_crypto_fips_enabled` |
| Rocky is not the vendor OS the content targets | `installed_OS_is_vendor_supported` |
| Depends on site-specific settings or review | `aide_scan_notification`, `accounts_authorized_local_users`, `network_configure_name_resolution`, `sysctl_user_max_user_namespaces_no_remediation`, `selinux_context_elevation_for_sudo`, `postfix_prevent_unrestricted_relay`, `chronyd_server_directive`, `sssd_enable_certmap`, `configure_usbguard_auditbackend` |

## Limits
This is a lab exercise, not a certified STIG assessment. Full scan reports are not
published because they include system account data.
