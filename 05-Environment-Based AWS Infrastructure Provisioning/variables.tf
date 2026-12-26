#Project Name 
variable "project_name" {
  description = "Project Name"
  type        = string
  default     = "EventCrm"
}

#Deployment Environment
variable "environment" {
  description = "deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "Environment must be one of: dev, qa, prod"
  }
}


#Ec2 instance type
variable "instance_type" {
  description = "Ec2 instance type"
  type        = string

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "Instance type must be one of: t3.micro, t3.small, t3.medium"
  }
}

#Root Volume size 
variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number

  validation {
    condition     = contains([10, 20, 30], var.root_volume_size)
    error_message = "Root volume size must be one of: 10, 20, 30"
  }
}