# Launch EC2 Using Dynamically Fetched AMI – Terraform

## Project Overview
Provisioned an AWS EC2 instance using Terraform without hardcoding the AMI ID, VPC ID, or Subnet ID.

## Technologies Used
- AWS EC2
- AWS VPC
- AWS SSM Parameter Store
- Terraform
- AWS CLI

## AWS Configuration

| Configuration | Value |
|---|---|
| Region | ap-southeast-2 |
| AMI | Amazon Linux 2023 (Dynamic) |
| Instance Type | t3.micro |
| VPC | Existing Default VPC |
| Subnet | Dynamically Selected |
| Public IP | Disabled |
| EBS | 8 GB, gp3, Encrypted |
| Instance Name | Terraform-Day04-Server |

## Implementation Steps

**1. Fetch existing AWS resources**

Used Terraform data sources to dynamically retrieve:
- Latest Amazon Linux 2023 AMI using AWS SSM Parameter Store.
- Existing default VPC.
- Available subnets.

**2. Create Security Group**

Created a Security Group using Terraform with no inbound rules and outbound internet traffic permitted.

**3. Launch EC2 Instance**

Created an EC2 instance with:
- Dynamically fetched AMI.
- Dynamically selected subnet.
- Newly created Security Group.
- No public IP.
- IMDSv2 enforced.
- Encrypted root EBS volume.

**4. Verify Infrastructure**

Used Terraform outputs and AWS CLI to verify EC2 instance details, networking, Security Group, and EBS encryption.

**5. Cleanup**

Destroyed the EC2 instance and Security Group using:

```bash
terraform destroy
```

## Terraform Commands

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

## Key Concepts Learned
- Terraform Data Sources
- Dynamic AMI Discovery
- VPC and Subnet Discovery
- EC2 Provisioning
- Security Group Management
- Terraform Outputs
- IMDSv2 and EBS Encryption
- Infrastructure Cleanup

## Result
Successfully provisioned and verified an AWS EC2 instance using Terraform with dynamically discovered AWS resources.