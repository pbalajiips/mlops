# Tenant configuration

Ansible sets up each tenant on the AKS, GKE and EKS clusters that Terraform creates: a namespace, resource quota, default limits, network policy and role binding.

## Setup

```bash
cd ansible
pip install -r requirements.txt
ansible-galaxy collection install -r requirements.yml
```

Each cluster needs a kubeconfig context named as in `inventory/<env>.yml`, for example `mlops-dev-aks`. `az aks get-credentials` uses the cluster name by default. For EKS, pass `--alias` to `aws eks update-kubeconfig`. For GKE, run `kubectl config rename-context` after `gcloud container clusters get-credentials`.

## Run

Edit `inventory/group_vars/all.yml`, then:

```bash
ansible-playbook -i inventory/dev.yml playbooks/tenants.yml
```

Use `--limit dev-gke` to target one cluster.

## Before relying on it

- **Network policies are not enforced yet.** The Terraform modules don't turn on enforcement, so enable it on each cluster first.
- Tenant pods can't reach the internet or cloud APIs. Add egress rules for what they need.
- Pods must meet the `restricted` Pod Security Standard, for example by running as non-root.
