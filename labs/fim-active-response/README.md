# Lab 04: Real-Time File Integrity Monitoring (FIM) & Automated Active Response

## Objective
Implement kernel-level File Integrity Monitoring (FIM) with `auditd` who-data attribution on an Ubuntu 24.04 endpoint and configure automated Active Response (`firewall-drop`) on the Wazuh Manager to detect and contain SSH brute-force attacks in real time.

## Lab Architecture
* **Wazuh SIEM / Manager (`192.168.135.131`)**: Central log ingestion, correlation rules (`550`, `553`, `554`, `5712`), and Active Response orchestration.
* **Ubuntu Server 24.04 (`192.168.135.130`)**: Monitored endpoint running `wazuh-agent` and `auditd` for real-time who-data tracking and local `iptables` enforcement.
* **Kali Linux (`192.168.135.129`)**: Simulated threat actor executing unauthorized configuration tampering and SSH brute-force attempts.

---

## Implementation Summary

### 1. Real-Time FIM & `auditd` Who-Data Attribution (Ubuntu Endpoint)
Configured `<syscheck>` in `/var/ossec/etc/ossec.conf` on `ubuntu-server-2404` to monitor critical authentication and SSH configuration paths with cryptographic hash verification (`MD5`, `SHA1`, `SHA256`), content diffs, and kernel audit attribution:

```xml
<directories check_all="yes" whodata="yes" report_changes="yes">/etc/ssh/sshd_config.d,/etc/passwd</directories>
```

Verified active kernel watches with `sudo auditctl -l | grep wazuh_fim` and confirmed `wazuh-syscheckd: INFO: (6019): File integrity monitoring real-time Whodata engine started`.

### 2. Automated Active Response (`firewall-drop`)
Configured `<active-response>` in `/var/ossec/etc/ossec.conf` on the Wazuh Manager to automatically block source IPs triggering SSH brute-force rules (`5712`, `5763`) for 600 seconds:

```xml
<active-response>
  <disabled>no</disabled>
  <command>firewall-drop</command>
  <location>local</location>
  <rules_id>5712,5763</rules_id>
  <timeout>600</timeout>
</active-response>
```

---

## Validation & Evidence

### 1. Full File Lifecycle Detection (`554`, `550`, `553`)
Simulated creation, modification (`PermitRootLogin yes`), and deletion of `/etc/ssh/sshd_config.d/98-rogue-test.conf`. Wazuh correlated the file integrity alerts alongside `sudo` privilege escalation events (`5402`).

![FIM Events Timeline](evidence/01-fim-events-timeline.png)

### 2. Who-Data Attribution & Cryptographic Checksum Verification
Inspected alert `rule.id: 550` (*Integrity checksum changed*) confirming `Mode: whodata` tracking and full `MD5`, `SHA1`, and `SHA256` before/after hashes.

![FIM Whodata and Checksum Details](evidence/02-fim-whodata-checksum-details.png)

### 3. Simulated SSH Brute-Force & Automated Containment
Executed 10 rapid invalid-user SSH connection attempts from Kali (`192.168.135.129`) against Ubuntu Server (`192.168.135.130`). Within 10 seconds, ICMP reachability dropped from `0%` packet loss to `100%` packet loss.

![Kali SSH Brute Force Blocked](evidence/03-kali-ssh-bruteforce-blocked.png)

Verified on Ubuntu Server that `wazuh-execd` invoked `active-response/bin/firewall-drop` on `rule.id: 5712` and inserted an `iptables` `DROP` rule for `192.168.135.129`.

![Ubuntu iptables Drop and Active Response Log](evidence/04-ubuntu-iptables-active-response.png)

---

## Framework & Compliance Mapping
| Control / Framework | ID | Coverage Demonstrated |
| :--- | :--- | :--- |
| **NIST SP 800-53** | `SI-7` | Software, Firmware, and Information Integrity (real-time FIM & hash diffs) |
| **NIST SP 800-53** | `SI-4` / `IR-4` | System Monitoring & Incident Handling (automated `firewall-drop` containment) |
| **NIST SP 800-53** | `AU-6` / `AU-14` | Audit Record Review, Analysis, and Reporting (`auditd` who-data attribution) |
| **MITRE ATT&CK** | `T1565.001` | Stored Data Manipulation (unauthorized SSH config modification) |
| **MITRE ATT&CK** | `T1110` | Brute Force (automated blocking of SSH credential access attempts) |