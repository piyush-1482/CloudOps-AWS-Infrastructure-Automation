variable "project_name" {
  description = "Name of the CloudOps project"
  type        = string
  default     = "cloudops"
}

variable "vpc_cidr" {
  description = "CIDR block for the CloudOps VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
  default     = "ap-south-1a"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
variable "key_name" {
  description = "AWS EC2 key pair name for CloudOps"
  type        = string
  default     = "cloudops-key"
}
variable "ssh_allowed_cidr" {
  description = "Public IPv4 CIDR allowed to SSH to the EC2 instance"
  type        = string
}
