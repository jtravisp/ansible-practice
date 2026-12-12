#!/usr/bin/env bash
# Rebuild the practice droplet via CI, then configure it with Ansible.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
export AWS_PROFILE="${AWS_PROFILE:-tf-sandbox}"

echo "==> Triggering terraform apply"
run_url=$(gh workflow run terraform.yml -f action=apply 2>&1 | grep -o 'https://github.com/[^ ]*/actions/runs/[0-9]*') \
  || { echo "Failed to start workflow (is gh logged in?)"; exit 1; }
run_id=${run_url##*/}
echo "==> Approve the production deployment: $run_url"

gh run watch "$run_id" --exit-status

ip=$(terraform -chdir=terraform output -raw droplet_ip)
echo "==> Droplet IP: $ip"

cat > ansible/inventory.ini <<EOF
[web]
ansible-web-01 ansible_host=$ip

[web:vars]
ansible_user=root
EOF

echo "==> Waiting for SSH"
ssh-keygen -R "$ip" >/dev/null 2>&1 || true
until ssh -o ConnectTimeout=5 -o StrictHostKeyChecking=accept-new -o BatchMode=yes root@"$ip" true 2>/dev/null; do
  sleep 5
done

echo "==> Running playbook"
cd ansible && ansible-playbook site.yml
curl -sI "http://$ip" | grep -i x-managed-by
