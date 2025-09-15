# Terraform EC2 Multi-Environment Deployment

This repository contains Terraform code to provision **EC2 instances** for multiple environments (**Dev, Staging, and Prod**) using **Terraform Workspaces**. The project follows best practices for infrastructure as code (IaC) and environment segregation.

---

## Project Overview

* Provision **EC2 instances** for 3 separate environments: Dev, Staging, and Prod.
* Use **Terraform Workspaces** to maintain **separate state files** per environment.
* Utilize `.tfvars` files to store environment-specific variables.
* All infrastructure is **modular and reusable**.

---

## Folder Structure

```
terraform-workspaces-ec2/
├── main.tf          # EC2 resource definition
├── variables.tf     # Input variables
├── outputs.tf       # Outputs like instance ID and public IP
├── dev.tfvars       # Dev environment variables
├── staging.tfvars   # Staging environment variables
├── prod.tfvars      # Prod environment variables
├── README.md
```

---

## Setup & Usage

### 1. Clone the repository

```bash
git clone https://github.com/imrankhanmohammad257/terraform-workspaces-ec2.git
cd terraform-workspaces-ec2
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Create Terraform Workspaces

```bash
terraform workspace new dev
terraform workspace new staging
terraform workspace new prod
```

### 4. Apply Terraform for Each Environment

#### Dev

```bash
terraform workspace select dev
terraform apply -var-file="dev.tfvars"
```

#### Staging

```bash
terraform workspace select staging
terraform apply -var-file="staging.tfvars"
```

#### Prod

```bash
terraform workspace select prod
terraform apply -var-file="prod.tfvars"
```

---

## Outputs

* `ec2_id` – The EC2 instance ID for the selected environment.
* `ec2_public_ip` – The public IP of the EC2 instance.

---

## Best Practices

* Never commit `.terraform` or `.tfstate` files to GitHub.
* Use `.gitignore` to exclude sensitive files like PEM keys:

```
.terraform/
*.tfstate
*.tfstate.backup
.terraform.lock.hcl
*.pem
*.key
```

* Use separate `.tfvars` files for each environment to avoid accidental changes.

---

## Author

**Mohammad Khan** – DevOps & Cloud Engineer
Portfolio: [imrankhan.online](https://imrankhan.online)
GitHub: [imrankhanmohammad257](https://github.com/imrankhanmohammad257)
