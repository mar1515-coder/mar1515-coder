# Lab 02: SSH Brute-Force Simulation & Wazuh SIEM Detection (`T1110`)

## Objective
Simulate SSH service enumeration and brute-force authentication attempts from Kali Linux against an Ubuntu Server endpoint monitored by Wazuh SIEM, validate detection rules and MITRE ATT&CK mapping, and document triage and remediation findings.

## Lab Environment & Roles
- **Attacker / Simulation Host:** Kali Linux 2026.3 (`192.168.135.129`)
- **Target Endpoint:** Ubuntu Server 24.04 (`192.168.135.130`), OpenSSH (`22/tcp`), Wazuh Agent (`001`)
- **SIEM Platform:** Wazuh 4.14.11 (`192.168.135.131`)

## Attack Simulation & Timeline (Dec 7, 2026)
1. **Service & Agent Verification:** Confirmed `ssh.service` and `wazuh-agent.service` were active and running on `ubuntu-server-2404` (`192.168.135.130`).
   ![Ubuntu SSH and Wazuh Agent Status](evidence/01-ubuntu-ssh-agent.png)
2. **Service Enumeration (`T1046`):** Executed `nmap -sV -p 22 192.168.135.130` (`10:19:58`), identifying OpenSSH open on `22/tcp`.
3. **SSH Brute-Force Simulation (`T1110`):** Executed `hydra -l mrusnak -P passwords.txt -t 4 ssh://192.168.135.130` (`10:20:21–10:20:31`), testing 10 passwords against user `mrusnak` (0 valid passwords found).
   ![Kali Nmap and Hydra Execution](evidence/02-kali-nmap-hydra.jpg)

## Detection & Triage Findings
- **Alert Spike & Events (10 hits):** Wazuh Threat Hunting captured failed SSH logins (`Rule 5760`, Level 5) and the correlated brute-force alert (`Rule 5763`, Level 10: `sshd: brute force trying to get access to the system. Authentication failed.`).
  ![Wazuh Threat Hunting Events and Spike](evidence/03-wazuh-events-spike.jpg)
- **MITRE ATT&CK & Compliance Context:** Alert `_id`: `ucMXUaIBwOlBe6c2pckD` (`wazuh-alerts-4.x-2026.12.07`) mapped to **Credential Access (`T1110` — Brute Force)** with frequency: `8` and compliance tags across NIST 800-53 (`SI.4`, `AU.14`, `AC.7`), PCI DSS, HIPAA, GDPR, and TSC.
  ![Wazuh Alert JSON Top](evidence/04-wazuh-alert-json-1.png)
  ![Wazuh Alert JSON Bottom](evidence/05-wazuh-alert-json-2.jpg)
  ![Wazuh MITRE ATT&CK Dashboard](evidence/06-wazuh-mitre-view.jpg)
- **Raw Alert Payload & Incident Report:**
  - See [detections/sample-alert.json](detections/sample-alert.json)
  - See [docs/incident-report.md](docs/incident-report.md)

## Remediation & Hardening Recommendations
1. Disable password authentication (`PasswordAuthentication no`) in `/etc/ssh/sshd_config` and require SSH key-based authentication.
2. Restrict SSH (`22/tcp`) access via host firewall (`ufw`) to trusted management hosts.
3. Configure Wazuh Active Response (`firewall-drop`) on `Rule 5763` to automatically block repeat brute-force source IPs.

## Navigation
- Return to **[Repository Overview](../../README.md)** or **[Lab 01: Multi-VM Security Lab Build & Image Integrity Verification](../wazuh-lab-setup/README.md)**.
