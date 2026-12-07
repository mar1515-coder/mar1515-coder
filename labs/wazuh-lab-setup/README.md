# Lab 01: Multi-VM Security Lab Build & Image Integrity Verification

## Objective
Verify the cryptographic integrity of downloaded virtual machine images before deployment and stand up an isolated VMware Workstation Pro security operations lab (`192.168.135.0/24`) for log ingestion, detection engineering, and alert triage.

## Pre-Deployment Integrity Verification
Before importing VM images into VMware Workstation Pro, file hashes were calculated on the Windows host and compared directly against vendor checksums:

- **Kali Linux VMware Image (`SHA256`):** Verified `kali-linux-2026.3-vmware-amd64.7z` via `certutil -hashfile ... SHA256` against the official Kali SHA256sum (`f7a008dfc78de660f8e98b8cbbf94c36688e5441bf53d6c32643f0573177a096`).

  ![Kali Linux SHA256 Checksum Verification](evidence/01-kali-sha256-verification.jpg)

- **Wazuh Virtual Machine (`SHA512`):** Verified `wazuh-4.14.11.ova` via `Get-FileHash ... -Algorithm SHA512` against `wazuh-4.14.11.ova.sha512` (`407652ecb7505cb6cf91df076d1257f33038f6dfb6b867bcad491b109c26bedc2ebda880acda5ea1252d9b29b68e83b722ab64de41cbc7869807a3b87918b6c8`).

  ![Wazuh OVA SHA512 Checksum Verification](evidence/02-wazuh-sha512-verification.png)

## Lab Topology Summary
- **Wazuh 4.14.11 (`192.168.135.131`):** SIEM Manager, Indexer, and Dashboard
- **Ubuntu Server 24.04 (`192.168.135.130`):** Monitored target endpoint running OpenSSH and Wazuh Agent (`001`)
- **Kali Linux 2026.3 (`192.168.135.129`):** Simulated attacker host running `nmap` and `hydra`

## Next Lab
- Proceed to **[Lab 02: SSH Brute-Force Simulation & Wazuh SIEM Detection (`T1110`)](../wazuh-ssh-bruteforce/README.md)** for attack execution, alert triage, and incident reporting.
