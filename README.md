# Michael Rusnak

**CompTIA Security+ Certified | Security Operations | GRC**  
**Aspiring Cybersecurity Engineer**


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

To practice threat detection, log ingestion, incident investigation,
and automated response, I built an isolated multi-VM security operations
lab using **VMware Workstation Pro**.

The virtual machines operate on a private NAT network
(`192.168.135.0/24`).

The Wazuh dashboard is accessed through a web browser on the
Windows host, outside the virtual-machine environment.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"fontSize": "20px"}}}%%
flowchart LR

    subgraph NAT["VMware NAT Lab Network - 192.168.135.0/24"]
        direction LR

        KALI["KALI LINUX 2026.3<br/>192.168.135.129<br/>Simulated Attacker<br/>Nmap / Hydra"]

        UBUNTU["UBUNTU SERVER 24.04<br/>192.168.135.130<br/>Monitored Endpoint<br/>OpenSSH / Wazuh Agent"]

        WAZUH["WAZUH SIEM 4.14.11<br/>192.168.135.131<br/>Manager / Indexer<br/>Detection Engine"]
    end

    ANALYST["WINDOWS HOST<br/>SOC Analyst Browser<br/>Wazuh Dashboard<br/>Investigation / Reporting"]

    KALI -->|"1. Authorized Lab Simulation<br/>T1046 / T1110.001"| UBUNTU

    UBUNTU -->|"2. Authentication Logs<br/>FIM Events / TCP 1514"| WAZUH

    WAZUH -->|"3. Dashboard Access<br/>HTTPS / TCP 443"| ANALYST

    classDef attacker fill:#FDE8E8,stroke:#DC2626,color:#7F1D1D,stroke-width:2px;
    classDef endpoint fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A,stroke-width:2px;
    classDef siem fill:#DCFCE7,stroke:#16A34A,color:#14532D,stroke-width:2px;
    classDef analyst fill:#F3E8FF,stroke:#9333EA,color:#581C87,stroke-width:2px;

    class KALI attacker;
    class UBUNTU endpoint;
    class WAZUH siem;
    class ANALYST analyst;

    style NAT fill:transparent,stroke:#64748B,stroke-width:2px,color:#E5E7EB
```

### Security Monitoring Workflow

1. **Attack Simulation:** Kali Linux generates authorized security
   test activity against the Ubuntu endpoint.

2. **Event Collection:** The Wazuh agent collects authentication
   logs and file integrity monitoring events.

3. **Detection:** The Wazuh Manager processes security events
   using detection rules.

4. **Investigation:** The analyst accesses the Wazuh dashboard
   through a browser on the Windows host.

5. **Response:** Security findings are investigated, documented,
   and addressed through defensive remediation.

### Lab Security Boundaries

- VMware Workstation Pro hosts the isolated lab environment.
- The lab uses a private NAT network.
- Simulated activity is limited to authorized lab systems.
- The Windows host provides browser-based access to Wazuh.
- No production systems are included in the lab.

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
