# Michael Rusnak

**CompTIA Security+ Certified** | Transitioning into Cybersecurity  
Aspiring **SOC Analyst** & **GRC Analyst**

[![CompTIA Security+](https://img.shields.io/badge/CompTIA-Security%2B-brightgreen?style=for-the-badge&logo=comptia)](https://www.comptia.org/certifications/security)
[![Open to Work](https://img.shields.io/badge/Status-Open%20to%20Work-success?style=for-the-badge)](https://www.linkedin.com/in/michael-rusnak-576567b7)
[![Location](https://img.shields.io/badge/Location-Parrish%2C%20FL%20%7C%20Remote-blue?style=for-the-badge)](#)
[![Email](https://img.shields.io/badge/Email-Mrusnak1515%40gmail.com-red?style=for-the-badge&logo=gmail)](mailto:Mrusnak1515@gmail.com)

---

### About Me

CompTIA Security+ certified professional with more than a decade of high-stakes operational leadership as a Fire Captain/Paramedic and business ownership experience. I bring proven strengths in **incident response**, **compliance enforcement**, **risk awareness**, **standard operating procedures**, and **team leadership** under pressure.

I’m actively transitioning into cybersecurity and seeking onsite, hybrid, or remote **SOC Analyst**, **GRC Analyst**, or Security Operations roles where operational discipline and continuous learning can deliver immediate value.

---

### Core Competencies

| Domain | Skills |
|--------|--------|
| **Incident Response** | Multi-agency incident command, HAZMAT response, chain-of-custody, documentation under pressure |
| **Compliance & GRC** | Regulatory compliance, code enforcement, quality assurance reviews, policy & procedure development |
| **Operations** | Standard Operating Guidelines (SOGs), process improvement, risk identification, training & mentoring |
| **Leadership** | Station command, Field Training Officer, stakeholder communication, fiduciary/governance responsibility |

---

### SOC Home Lab Architecture

To practice end-to-end threat detection, log ingestion, and alert triage, I built an isolated multi-VM security operations lab in **VMware Workstation Pro** on a private NAT network (`192.168.135.0/24`).

```mermaid
flowchart LR
    subgraph NAT["VMware Isolated NAT Network (192.168.135.0/24)"]
        KALI["<b>Kali Linux 2026.3</b><br/>Simulated Attacker<br/>Nmap / Hydra"]
        UBUNTU["<b>Ubuntu Server 24.04 LTS</b><br/>Monitored Target (192.168.135.130)<br/>OpenSSH + Wazuh Agent (ID: 001)"]
        WAZUH["<b>Wazuh 4.14.11</b><br/>SIEM & Detection Engine (192.168.135.131)<br/>Manager, Indexer & Dashboard"]
    end

    KALI -- "1. Recon (T1046) & SSH Brute-Force (T1110.001)<br/>TCP/22" --> UBUNTU
    UBUNTU -- "2. /var/log/auth.log & FIM Telemetry<br/>TCP/1514" --> WAZUH
    WAZUH -- "3. Rule 5760 / 5763 Alert Triage<br/>HTTPS/443" --> ANALYST["<b>SOC Analyst Workstation</b><br/>Triage, JSON Inspection & Reporting"]
```

| Virtual Machine | Role | IP Address | Key Tooling & Telemetry |
|-----------------|------|------------|-------------------------|
| **Wazuh 4.14.11** | SIEM / Detection Engine | `192.168.135.131` | Wazuh Manager, Indexer, Dashboard, `sshd` ruleset |
| **Ubuntu Server 24.04** | Monitored Linux Endpoint | `192.168.135.130` | OpenSSH Server, `wazuh-agent` (`001`), `/var/log/auth.log` |
| **Kali Linux 2026.3** | Adversary Simulation Host | `192.168.135.129` | `nmap`, `hydra` (MITRE ATT&CK `T1046` & `T1110`) |

---

### Hands-On Labs & Projects

I’m building practical SOC and GRC skills through structured, repeatable labs. All write-ups, architecture notes, screenshots, and triage reports are documented in this repository.

| Lab | Focus Area | Status | Link |
|-----|------------|--------|------|
| **Lab 01** | Multi-VM Lab Build & Image Integrity Verification | 🟢 Completed | [View Lab Write-Up](labs/wazuh-lab-setup/README.md) |
| **Lab 02** | SSH Brute-Force Detection & SOC Triage (`T1110`) | 🟢 Completed | [View Lab Write-Up](labs/wazuh-ssh-bruteforce/README.md) |
| **Lab 03** | Linux Host Hardening & NIST 800-53 Compliance Assessment | 🟢 Completed | [View Lab Write-Up](labs/linux-hardening-grc/README.md) |
| **Lab 04** | Real-Time File Integrity Monitoring (FIM) & Automated Active Response | 🟢 Completed | [View Lab Write-Up](labs/fim-active-response/README.md) |


---

### Professional Experience Highlights (Transferable)

**Owner / Operator – The UPS Store** (Longboat Key, FL)  
- Brought a previously non-compliant location into full corporate and regulatory compliance  
- Designed new operational procedures (first UPS Store nationally to offer vehicle shipping)  
- Managed high-value shipments requiring chain-of-custody awareness and secure handling  

**Captain / Paramedic – Texas City Fire Department**  
- Directed multi-agency incident command for complex emergencies and HAZMAT incidents  
- Conducted commercial inspections and enforced regulatory codes  
- Developed Standard Operating Guidelines and performed quality assurance on reports  
- Served as Field Training Officer and chaired the Firefighters Pension Fund (fiduciary responsibility)  

---

### Certifications

- **CompTIA Security+**
- Notary Public
- Firefighter / Paramedic
- HAZMAT Technician
- Fire Officer I & II
- Fire Instructor I & II
- Fire Investigator / Fire Inspector
- Aircraft Rescue Firefighter (ARFF)

---

### Education

- **Bachelor of Science** — Fitness and Human Performance  
  University of Houston–Clear Lake (2018)
- **Associate’s Degree** — Fire Science  
  Pima Community College (2007)

---

### Currently Focused On

- Building hands-on SOC and GRC lab experience
- Strengthening practical skills in log analysis, incident response, and compliance frameworks
- Preparing for entry or mid-level cybersecurity roles

---

### Let’s Connect

I’m actively looking for opportunities where I can apply operational leadership and continuous learning to real security challenges.

- 📧 **Email**: [Mrusnak1515@gmail.com](mailto:Mrusnak1515@gmail.com)
- 🔗 **LinkedIn**: [linkedin.com/in/michael-rusnak-576567b7](https://www.linkedin.com/in/michael-rusnak-576567b7)
- 📍 Based in Parrish / Ellenton, Florida — open to remote

---

*Thank you for visiting. I update this page as I complete new labs and projects.*
