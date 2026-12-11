#!/bin/bash
echo "=== LAB 03 AUDIT: $(date) ==="
echo -e "\n--- 1. UFW FIREWALL STATUS ---"
sudo ufw status verbose
echo -e "\n--- 2. EFFECTIVE SSHD CONFIGURATION ---"
sudo sshd -T | grep -E "permitrootlogin|passwordauthentication|maxauthtries|logingracetime|x11forwarding"
echo -e "\n--- 3. PASSWORD EXPIRATION POLICY ---"
grep -E "^PASS_MAX_DAYS" /etc/login.defs
echo -e "\n--- 4. WAZUH AGENT STATUS ---"
systemctl is-active wazuh-agent
