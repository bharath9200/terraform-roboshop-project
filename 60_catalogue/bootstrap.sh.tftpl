# #!/bin/bash
# component=$1
# env=$2
# sudo dnf install ansible -y
# cd /tmp
# git clone https://github.com/bharath9200/ansible-roles.git
# cd ansible-roles
# git pull
# ansible-playbook -e component=$component main.yaml



#!/bin/bash
set -euo pipefail

component=$1
env=$2

sudo dnf install -y ansible git

if [ ! -d /tmp/ansible-roles/.git ]; then
  git clone https://github.com/bharath9200/ansible-roles.git /tmp/ansible-roles
fi

cd /tmp/ansible-roles
git pull --ff-only
ansible-playbook -e "component=${component}" -e "env=${env}" main.yaml