# Environment-Based AWS Infrastructure Provisioning using Terraform

## Project Overview
This project uses reusable Terraform configuration to provision AWS infrastructure for three environments: Development, Staging, and Production.

## Environments

| Environment | EC2 Instance | Root Volume |
|---|---|---|
| Development | t3.micro | 10 GB |
| Staging | t3.small | 20 GB |
| Production | t3.medium | 30 GB |

## AWS Resources
- EC2 instance using the latest Amazon Linux 2023 AMI.
- Environment-specific Security Group.
- Encrypted GP3 root EBS volume.
- Private EC2 instance (public IP disabled).
- IMDSv2 enforced.

## Terraform Concepts Practiced
- Variables and `.tfvars` files.
- Local values and resource naming.
- AWS data sources.
- Dynamic AMI and subnet selection.
- Provider default tags.
- Terraform workspaces.
- Plan, apply, validate, and destroy.

## Project Structure
```text
05-Environment-Based-Infrastructure/
├── terraform.tf
├── provider.tf
├── variables.tf
├── locals.tf
├── data.tf
├── security-group.tf
├── ec2.tf
├── outputs.tf
├── dev.tfvars
├── stage.tfvars
├── prod.tfvars
└── .gitignore
```

## Deployment

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Create a development plan:

```bash
terraform plan -var-file="dev.tfvars"
```

Apply development infrastructure:

```bash
terraform apply -var-file="dev.tfvars"
```

## AWS Authentication
Configure AWS CLI with the required profile:

```bash
aws configure --profile terraform-iac-user
```

The provider uses the `terraform-iac-user` profile.

## Cleanup

```bash
terraform destroy -var-file="dev.tfvars"
```

## Key Learning
Learned how to maintain reusable Terraform configurations and provision environment-specific AWS infrastructure using variables, local values, data sources, and workspaces.

**Note:** The original EC2 Free Tier eligibility check rejected the development instance type in this AWS account. Verify account eligibility and pricing before applying the plan.