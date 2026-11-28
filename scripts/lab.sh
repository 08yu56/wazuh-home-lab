#!/usr/bin/env bash
# =============================================================
# lab.sh - Wazuh home lab attack simulation
#
# Generates harmless "suspicious" activity on a Wazuh AGENT so
# alerts show up in the Wazuh dashboard:
#   - failed SSH logins with fake usernames
#   - unauthorized sudo attempts
#   - user/group changes
#   - file integrity changes (create, edit, chmod, delete)
#
# Usage:  sudo bash lab.sh
# Run on the agent VM only, NOT the Wazuh server.
# FOR USE ON YOUR OWN LAB MACHINES ONLY.
# =============================================================

U=wazuhlab; G=lab_group; D=/opt/fim_lab; C=/var/ossec/etc/ossec.conf

echo ">> Setting up..."
apt install -y openssh-server >/dev/null 2>&1
systemctl enable --now ssh >/dev/null 2>&1
mkdir -p $D
# Tell the Wazuh agent to watch the test folder in real time
grep -q "$D" $C || sed -i '0,/<syscheck>/s|<syscheck>|<syscheck>\n    <directories realtime="yes" check_all="yes">/opt/fim_lab</directories>|' $C
systemctl restart wazuh-agent
sleep 20
id $U &>/dev/null || useradd -m -s /bin/bash $U

for i in 1 2 3; do
  echo ">> Round $i: failed SSH logins"
  for u in admin oracle test postgres ftpuser guest backup support; do
    ssh -o BatchMode=yes -o StrictHostKeyChecking=no -o ConnectTimeout=3 $u@127.0.0.1 true &>/dev/null
    sleep 1
  done

  echo ">> Round $i: unauthorized sudo"
  for _ in 1 2 3; do sudo -u $U sudo -n true &>/dev/null; sleep 1; done

  echo ">> Round $i: account changes"
  groupadd $G 2>/dev/null; sleep 1
  usermod -aG $G $U; sleep 1
  usermod -aG sudo $U; sleep 1
  gpasswd -d $U sudo &>/dev/null; sleep 1
  groupdel $G 2>/dev/null

  echo ">> Round $i: file changes"
  f=$D/payroll_$RANDOM.txt
  echo "confidential" > $f; sleep 2
  echo "tampered" >> $f; sleep 2
  chmod 777 $f; sleep 2
  rm -f $f
  sleep 5
done

echo ">> Cleaning up..."
userdel -r $U 2>/dev/null
echo ">> Done! Check your Wazuh dashboard in about a minute."
