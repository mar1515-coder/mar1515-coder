# Lab 03: Linux Host Hardening & NIST 800-53 Compliance Assessment

## Overview
This lab documents baseline assessment, host hardening, and compliance verification on an **Ubuntu 24.04.5 LTS** target (`ubuntu-server`, `192.168.135.130`) monitored by **Wazuh** (`Wazuh v4.14.11`) and tested from **Kali Linux** (`192.168.135.129`) within a VMware Workstation Pro lab environment.

## Objectives
- Capture a pre-hardening configuration and compliance baseline (`50%` CIS Ubuntu Linux 24.04 LTS Benchmark v1.0.0 score).
- Apply host hardening controls mapped to **NIST SP 800-53** (`AC-17`, `AC-7`, `IA-2`, `SC-7`, `IA-5(1)`).
- Verify SSH remote connectivity from the authorized lab subnet after enabling host firewall rules.
- Measure post-hardening compliance improvement in Wazuh Security Configuration Assessment (`52%` score, `+5` passed checks) and track remaining gaps in a POA&M.

## Hardening Controls Applied
1. **SSH Daemon Hardening (`NIST AC-17`, `AC-7`, `IA-2`)**: Created `/etc/ssh/sshd_config.d/99-hardening.conf` with `PermitRootLogin no`, `MaxAuthTries 3`, `LoginGraceTime 30`, and `X11Forwarding no`, validated configuration syntax (`sshd -t`), and restarted `ssh`.
2. **Host Firewall (`NIST SC-7`)**: Configured `ufw` with default incoming `deny`, default outgoing `allow`, allowed `22/tcp` from `192.168.135.0/24`, and enabled the firewall.
3. **Password Aging Policy (`NIST IA-5(1)`)**: Updated `PASS_MAX_DAYS` to `90` in `/etc/login.defs`.

## Compliance Results Summary
| Metric | Pre-Hardening | Post-Hardening | Delta |
| :--- | :---: | :---: | :---: |
| **CIS Benchmark Policy** | CIS Ubuntu Linux 24.04 LTS v1.0.0 | CIS Ubuntu Linux 24.04 LTS v1.0.0 | — |
| **SCA Compliance Score** | `50%` | `52%` | `+2%` |
| **Passed Checks** | `120` | `125` | `+5` |
| **Failed Checks** | `117` | `112` | `-5` |
| **Not Applicable** | `42` | `42` | `0` |

## Evidence
### 1. Pre-Hardening Wazuh SCA Baseline (`50%`)
![Pre-Hardening SCA Score](evidence/pre-harden-sca.png)

### 2. Post-Hardening Wazuh SCA Score (`52%`)
![Post-Hardening SCA Score](evidence/post-harden-sca.png)

### 3. Post-Hardening SSH Connectivity Verification from Kali
![Kali SSH Verification](evidence/kali-ssh-verification.png)

## NIST SP 800-53 Control Assessment Matrix
| Control | Control Name | Implementation & Evidence | Status |
| :--- | :--- | :--- | :--- |
| **AC-17** | Remote Access | Hardened SSH daemon settings (`PermitRootLogin no`, `LoginGraceTime 30`, `X11Forwarding no`) and verified SSH access from Kali (`192.168.135.129`). | Implemented |
| **SC-7** | Boundary Protection | Enabled `ufw` with default inbound `deny`, outbound `allow`, and `22/tcp` restricted to `192.168.135.0/24`. | Implemented |
| **IA-5(1)** | Authenticator Management (Password-based) | Set `PASS_MAX_DAYS` to `90` in `/etc/login.defs`. | Implemented |

## Plan of Action & Milestones (POA&M)
| ID | Weaknesses / Remaining CIS Gaps | Associated Control | Remediation Plan | Target Milestone |
| :--- | :--- | :--- | :--- | :--- |
| **POAM-01** | `112` CIS benchmark checks remain in `Failed` state (e.g., additional kernel, filesystem, and audit controls). | `CM-6`, `AU-2` | Triage remaining CIS Ubuntu 24.04 checks and apply additional hardening controls in a future lab. | Next GRC Lab |
| **POAM-02** | SSH password authentication remains enabled while testing lab credentials. | `IA-5(1)`, `AC-17` | Configure SSH key-based authentication and evaluate setting `PasswordAuthentication no` once verified. | Next Hardening Iteration |
