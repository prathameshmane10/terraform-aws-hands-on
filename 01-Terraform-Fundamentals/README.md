# Terraform Fundamentals

This folder contains small Terraform exercises that use the `hashicorp/local` provider, so no cloud account is required.

- `main.tf` creates `welcome.txt` with a short greeting.
- `Task/main.tf` uses `for_each` to create `dev.txt`, `qa.txt`, and `prod.txt`.

## Run an example

From this directory (or from `Task` for the task exercise), run:

```bash
terraform init
terraform plan
terraform apply
```

Remove generated resources when finished:

```bash
terraform destroy
```
