## Common
variable "project" {
  description = "skyline"
  type        = string
  default     = "skyline-ojm"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-2"
}

## Network
variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
  default     = "10.30.0.0/16"
}

variable "azs" {
  description = "AZ List"
  type        = list(string)
  default     = ["ap-northeast-2a", "ap-northeast-2c"]
}

variable "public_subnets" {
  description = "Public Subnet CIDR"
  type        = list(string)
  default     = ["10.30.10.0/24", "10.30.20.0/24"]
}

variable "private_subnets" {
  description = "Private Subnet CIDR"
  type        = list(string)
  default = [
    "10.30.11.0/24",
    "10.30.12.0/24",
    "10.30.13.0/24",
    "10.30.21.0/24",
    "10.30.22.0/24",
    "10.30.23.0/24"
  ]
}

## EKS
variable "eks_version" {
  description = "EKS cluster Kubernetes version"
  type        = string
  default     = "1.33"
}

variable "eks_instance_type" {
  description = "EKS Worker Node Instance Type"
  type        = string
  default     = "t3.medium"
}

variable "eks_desired" {
  description = "EKS Node Group Desired Capacity"
  type        = number
  default     = 2
}

variable "eks_min" {
  description = "EKS Node Group Min"
  type        = number
  default     = 1
}

variable "eks_max" {
  description = "EKS Node Group Max"
  type        = number
  default     = 4
}

## EC2 (Bastion, Mgmt)
variable "bastion_instance_type" {
  description = "Bastion EC2 Instance Type"
  type        = string
  default     = "t2.micro"
}

variable "mgmt_instance_type" {
  description = "Mgnt EC2 Instace Type"
  type        = string
  default     = "t3.medium"
}

## RDS
variable "rds_instance_class" {
  description = "RDS Instance Type"
  type        = string
  default     = "db.t3.medium"
}

variable "rds_engine" {
  description = "DB Engine"
  type        = string
  default     = "mysql"
}

variable "rds_engine_version" {
  description = "DB Engine Version"
  type        = string
  default     = "8.0"
}

variable "rds_allocated_storage" {
  description = "RDS Storage"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "RDS Database name"
  type        = string
}

variable "db_username" {
  description = "RDS master username"
  type        = string
}

variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}

