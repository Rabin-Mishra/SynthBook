variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (production, staging, dev)"
  type        = string
  default     = "production"
}

variable "vpc_cidr" {
  description = "CIDR block for SynthBook VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  description = "CIDR block for Public Subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for Public Subnet 2"
  type        = string
  default     = "10.0.2.0/24"
}

variable "ec2_instance_type" {
  description = "EC2 Instance type for application host"
  type        = string
  default     = "t3.medium"
}

variable "ssh_public_key" {
  description = "Public SSH key for EC2 instance access"
  type        = string
}

variable "db_name" {
  description = "PostgreSQL Database Name"
  type        = string
  default     = "synthbook_db"
}

variable "db_username" {
  description = "PostgreSQL Master Username"
  type        = string
  default     = "synthbook_admin"
}

variable "db_password" {
  description = "PostgreSQL Master Password"
  type        = string
  sensitive   = true
}
