# Terraform AWS S3 Bucket

This folder shows how to use the Terraform AWS provider to create and configure an Amazon S3 bucket. The resources are deployed to the `ap-southeast-2` AWS region using the `terraform-lab` AWS CLI profile.

## What Terraform creates

- An S3 bucket named `prathamesh-bucket-2004`
- Tags that identify the environment, project, and tool managing the bucket
- Bucket versioning, so older versions of uploaded files can be kept
- AES-256 server-side encryption for objects stored in the bucket
- Public-access blocks to prevent the bucket from being publicly accessible
- Bucket-owner-enforced ownership controls

## Files

- `providers.tf` configures Terraform and the AWS provider.
- `main.tf` defines the S3 bucket and its security settings.
- `outputs.tf` displays the bucket name, ARN, and region after deployment.

Run `terraform init`, `terraform plan`, and `terraform apply` to create the resources. Run `terraform destroy` to remove them when finished.
