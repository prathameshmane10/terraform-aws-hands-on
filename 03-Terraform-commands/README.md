# Terraform Commands Practical

This practical is a hands-on reference for common Terraform commands. The configuration uses the `hashicorp/local` provider to create three local files: `dev.txt`, `stage.txt`, and `prod.txt`. This makes it possible to practise Terraform safely without creating cloud resources.

`main.tf` defines the provider and local files, while `output.tf` prints the paths of the created files.

## Commands practised

### `terraform version`

Displays the installed Terraform version.

### `terraform init`

Initializes the working directory and downloads the required providers.

### `terraform init -upgrade`

Updates installed provider dependencies within the allowed version constraints.

### `terraform fmt`

Formats Terraform configuration files using Terraform's standard style.

### `terraform fmt -check -recursive`

Checks formatting in the current directory and its subdirectories without changing files.

### `terraform validate`

Checks that the configuration is syntactically valid and internally consistent.

### `terraform plan`

Previews the changes Terraform would make without applying them.

### `terraform plan -out=tfplan`

Saves the generated execution plan in a file named `tfplan`.

### `terraform plan -destroy`

Previews the resources that Terraform would destroy.

### `terraform plan -refresh-only`

Previews state updates based on the real infrastructure without proposing resource changes.

### `terraform plan -detailed-exitcode`

Returns an exit code that indicates whether Terraform found changes.

### `terraform apply`

Creates or updates resources after you approve the plan.

### `terraform apply tfplan`

Applies the execution plan previously saved in `tfplan`.

### `terraform apply -auto-approve`

Applies changes without asking for interactive confirmation.

### `terraform apply -replace=ADDRESS`

Forces Terraform to replace the resource at `ADDRESS`.

### `terraform apply -target=ADDRESS`

Applies changes only to the specified resource and its dependencies.

### `terraform apply -refresh-only`

Updates the state file from the actual infrastructure without changing resources.

### `terraform destroy`

Removes all resources managed by this configuration.

### `terraform show`

Displays the current Terraform state.

### `terraform show tfplan`

Displays the contents of the saved `tfplan` file.

### `terraform output`

Displays output values stored in the state.

### `terraform console`

Opens an interactive console for testing Terraform expressions.

### `terraform providers`

Lists the providers required by the configuration.

### `terraform graph`

Generates the resource dependency graph in DOT format.

### `terraform state list`

Lists the resources stored in the state file.

### `terraform state show ADDRESS`

Displays the state details for a specific resource.

For this configuration, an example resource address is `local_file.dev`. Use `terraform destroy` after practising to remove the generated local files.
