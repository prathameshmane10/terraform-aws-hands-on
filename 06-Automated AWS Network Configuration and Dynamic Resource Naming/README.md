# Automated AWS Network Configuration and Dynamic Resource Naming

This project uses Terraform to create an AWS VPC and six subnets across two Availability Zones. It calculates subnet CIDR blocks and resource names from a small set of inputs, so you do not have to enter each one manually.

## What it creates

- One VPC with DNS support and DNS hostnames enabled.
- Two subnets for each tier: public, application, and database.
- Names and tags for the VPC and subnets.

The tier names describe the intended use of the subnets. This configuration does not create an internet gateway, NAT gateway, or custom route tables, so a subnet named `public` does not automatically have internet access.

## How the code flows

1. `variables.tf` defines inputs such as the VPC CIDR, subnet size, and project name.
2. `data.tf` asks AWS for available Availability Zones in the configured region.
3. `locals.tf` selects two zones, defines six subnets, and calculates their names and CIDR blocks.
4. `vpc.tf` creates the VPC. `subnets.tf` uses `for_each` to create one subnet for each calculated definition. Each subnet refers to the VPC ID, so Terraform knows the VPC must exist first.
5. `outputs.tf` exposes the VPC ID, VPC CIDR, selected zones, subnet CIDRs, and subnet names.

`locals.tf` prepares values for other parts of the configuration; it does not create AWS resources on its own.

## Default subnet layout

With the default VPC CIDR `10.0.0.0/16` and subnet prefix length `/24`, the definitions produce:

| Subnet | Tier | Zone from the selected list | `netnum` | CIDR |
| --- | --- | --- | ---: | --- |
| `public-a` | public | first | 0 | `10.0.0.0/24` |
| `public-b` | public | second | 1 | `10.0.1.0/24` |
| `app-a` | application | first | 10 | `10.0.10.0/24` |
| `app-b` | application | second | 11 | `10.0.11.0/24` |
| `db-a` | database | first | 20 | `10.0.20.0/24` |
| `db-b` | database | second | 21 | `10.0.21.0/24` |

For example, `app-a` has `tier = "application"`, `az_index = 0`, `az_key = "a"`, and `netnum = 10`. With the defaults, its name is `eventcrm-dev-application-a`, and it uses the first selected zone.

The CIDR calculation calls `cidrsubnet` with the VPC CIDR, the difference between the subnet and VPC prefix lengths, and the subnet's `netnum`. With `/16` and `/24`, the difference is 8: `cidrsubnet("10.0.0.0/16", 8, 10)` produces `10.0.10.0/24`.

## Requirements

- Terraform 1.5.0 or later. The configuration pins the AWS provider to version 5.0.0.
- AWS credentials with permissions to discover Availability Zones and manage VPCs and subnets.
- An AWS CLI profile named `terraform-iac-user`, or an updated `profile` setting in `provider.tf`. The provider currently uses region `ap-southeast-2` (Sydney).
- At least two available Availability Zones in the selected region.

## Usage

From this directory, initialize Terraform and inspect the proposed changes:

```bash
terraform init
terraform plan
```

Create the resources after reviewing the plan:

```bash
terraform apply
```

Type `yes` when prompted to approve the changes. View the results with:

```bash
terraform output
```

To remove the resources managed by this configuration when they are no longer needed, run `terraform destroy` and review the plan before confirming. This deletes those resources from AWS.

## Inputs

| Variable | Default | Purpose |
| --- | --- | --- |
| `project_name` | `EventCRM` | Project name used in names and tags. |
| `environment` | `dev` | Environment used in names and tags. |
| `vpc_cidr` | `10.0.0.0/16` | Address range for the VPC. |
| `subnet_prefix_length` | `24` | Prefix length used for all six subnets. |
| `availability_zone_count` | `2` | Number of zones selected; validation requires exactly two. |
| `department` | `DevOps` | Department tag. |
| `managed_by` | `Terraform` | Management tool tag. |

You can override inputs at the command line, for example:

```bash
terraform plan -var="project_name=EventCRM" -var="environment=test"
```

The VPC CIDR validation uses `can(cidrhost(var.vpc_cidr, 0))` to check whether Terraform can parse the CIDR. Despite the error message mentioning IPv4, this check also accepts IPv6 CIDRs. The subnet prefix validation accepts values from 16 to 28, but your VPC and subnet prefixes must also leave enough subnet numbers for the definitions: the highest `netnum` is 21, which requires at least 5 additional prefix bits.

The provider's default tags are currently hard-coded in `provider.tf`. The VPC and subnets also receive tags from the input-based `local.common_tags`; resource-level tags take precedence where tag keys overlap.
