# Security Incident Triage Report — SSH Brute-Force Simulation

- **Incident ID:** `LAB-20261207-5763`
- **Date / Time (UTC):** December 7, 2026 (`15:20:31 UTC`)
- **Severity / Wazuh Rule:** High / Level 10 — Rule `5763` (`sshd: brute force trying to get access to the system. Authentication failed.`)
- **MITRE ATT&CK Mapping:** Credential Access — `T1110` (Brute Force) & Discovery — `T1046` (Network Service Discovery)
- **Status:** Contained & Verified (Simulated Lab Exercise)

## Executive Summary
On December 7, 2026, an SSH service scan and brute-force authentication simulation originated from Kali Linux (`192.168.135.129`) against Ubuntu Server 24.04 (`192.168.135.130`) within the isolated `192.168.135.0/24` lab network. Wazuh SIEM (`192.168.135.131`) ingested authentication telemetry via Wazuh Agent `001`, correlated repeated failed logins (`Rule 5760`), and triggered a Level 10 brute-force alert (`Rule 5763`). No valid credentials were compromised.

## Affected Assets & Network Context
- **Source / Attacker Host:** Kali Linux 2026.3 (`192.168.135.129`)
- **Target Endpoint:** Ubuntu Server 24.04 (`192.168.135.130`), OpenSSH (`22/tcp`), Wazuh Agent `001`
- **SIEM / Monitoring Host:** Wazuh 4.14.11 (`192.168.135.131`)
- **Targeted Account:** `mrusnak` (simulated test account)

## Timeline of Events
- **Service & Agent Check:** Verified `ssh.service` and `wazuh-agent.service` active on `ubuntu-server-2404` (`192.168.135.130`).
- **Service Enumeration (`T1046`):** Ran `nmap -sV -p 22 192.168.135.130`, confirming SSH open on port `22/tcp`.
- **Brute-Force Attempt (`T1110`):** Ran `hydra -l mrusnak -P passwords.txt -t 4 ssh://192.168.135.130` (10 candidate passwords tested; 0 successful logins).
- **SIEM Detection (`Rule 5763`):** Wazuh recorded 10 SSH authentication events and generated alert `_id: ucMXUaIBwOlBe6c2pckD` (`wazuh-alerts-4.x-2026.12.07`) with `frequency: 8`.

## Detection & Compliance Context
- **Alert & Telemetry Reference:** `../detections/sample-alert.json`
- **Compliance Frameworks Referenced in Rule:** NIST SP 800-53 (`SI.4`, `AU.14`, `AC.7`), PCI DSS, HIPAA, GDPR, and TSC.

## Remediation & Recommendations
1. Enforce SSH key-based authentication and set `PasswordAuthentication no` in `/etc/ssh/sshd_config`.
2. Restrict SSH (`22/tcp`) via host firewall rules (`ufw`) to approved jump/management hosts.
3. Enable Wazuh Active Response (`firewall-drop`) on `Rule 5763` to automatically block repeated authentication failures from a single source IP.
