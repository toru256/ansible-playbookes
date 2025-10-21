#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Header
echo -e "${YELLOW}=== GitLab Runner Deployment to Yandex Cloud ===${NC}"

# Check dependencies
check_deps() {
  for cmd in terraform ansible ssh; do
    if ! command -v $cmd &> /dev/null; then
      echo -e "${RED}Error: $cmd is not installed${NC}"
      exit 1
    fi
  done
}

# Terraform phase
deploy_infra() {
  echo -e "\n${YELLOW}[1/3] Deploying infrastructure...${NC}"
  cd terraform || exit 1
  
  terraform init
  terraform apply -auto-approve
  RUNNER_IP=$(terraform output -raw runner_external_ip)
  
  cd ..
}

# Ansible phase
configure_runner() {
  echo -e "\n${YELLOW}[2/3] Configuring GitLab Runner...${NC}"
  
  # Generate inventory
  cat > ansible/inventory.yml <<EOF
all:
  hosts:
    gitlab_runner:
      ansible_host: ${RUNNER_IP}
      ansible_user: ubuntu
      ansible_ssh_private_key_file: ~/.ssh/id_rsa
  vars:
    ansible_python_interpreter: /usr/bin/python3
EOF

  # Run Ansible
  cd ansible || exit 1
  ansible-playbook -i inventory.yml playbook.yml -vv
  cd ..
}

# Main flow
check_deps
deploy_infra
configure_runner

echo -e "\n${GREEN}=== Deployment completed! ==="
echo -e "Runner IP: ${RUNNER_IP}${NC}"
