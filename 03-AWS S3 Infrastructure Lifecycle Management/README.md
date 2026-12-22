# AWS S3 Infrastructure Lifecycle Management using Terraform

## Project Overview
Created and managed three AWS S3 buckets using Terraform to understand infrastructure provisioning, resource targeting, tag management, drift detection, and resource destruction.

## Technologies Used
- AWS S3
- Terraform
- AWS CLI
- AWS Region: `ap-southeast-2`

## Practical Tasks Completed

### 1. Create S3 Buckets
Created three buckets using Terraform:
- Development: `company-dev-`
- Staging: `company-stage-`
- Production: `company-prod-`

### 2. Initialize and Validate
```bash
terraform init
terraform fmt
terraform validate
```

### 3. Save and Apply Execution Plan
```bash
terraform plan -out=s3-create.tfplan
terraform show s3-create.tfplan
terraform apply s3-create.tfplan
```

### 4. Display Bucket Names
```bash
terraform output
```

### 5. Modify Bucket Tags
Updated tags for Development and Staging buckets.

```bash
terraform plan
terraform apply
```

### 6. Apply Changes Using Targeting
Applied changes only to the Development bucket.

```bash
terraform plan -target=aws_s3_bucket.dev_bucket
terraform apply -target=aws_s3_bucket.dev_bucket
```

In PowerShell, enter each command on one line and do **not** add a trailing backslash (`\`). The backslash is not a PowerShell line-continuation character and causes Terraform to reject the target address.

Then applied remaining changes normally:

```bash
terraform plan
terraform apply
```

### 7. Detect Configuration Drift
Manually modified a Production bucket tag through AWS Console.

Detected the difference:

```bash
terraform plan -refresh-only
terraform apply -refresh-only
```

Restored the desired configuration:

```bash
terraform plan
terraform apply
```

### 8. Destroy All Resources
After ensuring all buckets were empty:

```bash
terraform plan -destroy
terraform destroy
```


## Result
Successfully created, modified, verified, and destroyed three AWS S3 buckets using Terraform.
