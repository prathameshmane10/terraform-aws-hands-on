variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "EventCRM"
}

#Envronment variable
variable "environment" {
  description = "The environment for the resources"
  type        = string
  default     = "dev"
}


#vpc cidr variable
variable "vpc_cidr" {
  description = "CIDR block for the EventCrm VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "provide a valid IPv4 CIDR block"
  }
}


#subnet_prefix_length
variable "subnet_prefix_length" {
  description = "prefix length for all subnets"
  type        = number
  default     = 24

  validation {
    condition     = var.subnet_prefix_length >= 16 && var.subnet_prefix_length <= 28
    error_message = "Subnet Prefix length must be between /16 and /28"
  }
}



variable "availability_zone_count" {
  description = "Number of Availability zone count"
  type        = number
  default     = 2

  validation {
    condition     = var.availability_zone_count == 2
    error_message = "This project require exactly two availability zone"
  }
}


variable "department" {
  description = "Department responsible for the infrastructure"
  type        = string
  default     = "DevOps"

}


variable "managed_by" {
  description = "Tool managing the infrastructure"
  type        = string
  default     = "Terraform"
}