variable "project_name" {
  description = "Name of the Pathnex project"
  type        = string
  default     = "pathnex"
}

variable "vpc_cidr" {
  description = "CIDR range for the Pathnex VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR range for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}
variable "allowed_ssh_cidr" {
  description = "Trusted public IP address allowed to SSH, in CIDR notation"
  type        = string
  default     = "127.0.0.1/32"
}
variable "ami_id" {
  description = "Valid Amazon Linux AMI ID for the deployment region"
  type        = string
}
variable "db_username" {
  description = "RDS database administrator username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "RDS database administrator password"
  type        = string
  sensitive   = true
}
variable "private_subnet_2_cidr" {
  description = "CIDR range for the second private subnet"
  type        = string
  default     = "10.0.3.0/24"
}
