output "dev_file" {
  value = local_file.dev.filename
}

output "stage_file" {
  value = local_file.stage.filename
}

output "prod_file" {
  value = local_file.prod.filename
}