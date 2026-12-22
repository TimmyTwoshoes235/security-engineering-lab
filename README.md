# splunk-lab
Config-only export of a Docker Splunk lab (Splunk 9.4 + Universal Forwarder).
Contains saved searches, alerts, dashboards and settings. No indexed data, keys, passwords or personal info.

Restore: copy each `apps/<app>/local` and `users/` folder into `/opt/splunk/etc/` of a fresh `splunk/splunk:9.4` container, then restart.
