# Multi-cloud MLOps Terraform

Terraform scaffold for three environments (`dev`, `staging`, and `prod`) and three Kubernetes providers:

- Azure Kubernetes Service (AKS)
- Google Kubernetes Engine (GKE)
- Amazon Elastic Kubernetes Service (EKS)

Each environment stack creates one cluster per cloud. The reusable cluster implementations live under [`modules/`](./modules).

## Layout

```text
.
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
└── modules/
    ├── aks/
    ├── gke/
    └── eks/
```

## Usage

Run Terraform from an environment directory:

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and authenticate with the relevant cloud CLIs.
terraform init
terraform plan
terraform apply
```

Repeat for `staging` and `prod`. Before applying, copy the commented backend block from `backend.tf.example` into a real `backend.tf` (or another `.tf` file), then review the network, identity, and node-pool settings.

The scaffold intentionally does not create VPC/VNet/subnet resources. Supply existing network IDs/subnets through each environment's variables so networking can be managed independently.

## Authentication

Use the standard provider authentication mechanisms:

- Azure: `az login` or a service principal environment.
- GCP: Application Default Credentials or `GOOGLE_CREDENTIALS`.
- AWS: configured AWS profile/environment credentials.

Never commit `terraform.tfvars`, cloud credentials, kubeconfig files, or Terraform state.

Run `terraform plan` and review the output before every `terraform apply`.

CI checks formatting and validates all three environments on every push and pull request.
