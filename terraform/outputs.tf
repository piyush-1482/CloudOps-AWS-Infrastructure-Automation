output "vpc_id" {
  description = "CloudOps VPC ID"
  value       = aws_vpc.cloudops_vpc.id
}

output "vpc_cidr" {
  description = "CloudOps VPC CIDR block"
  value       = aws_vpc.cloudops_vpc.cidr_block
}

output "public_subnet_id" {
  description = "CloudOps public subnet ID"
  value       = aws_subnet.cloudops_public_subnet.id
}

output "internet_gateway_id" {
  description = "CloudOps Internet Gateway ID"
  value       = aws_internet_gateway.cloudops_igw.id
}

output "route_table_id" {
  description = "CloudOps public route table ID"
  value       = aws_route_table.cloudops_public_rt.id
}
output "security_group_id" {
  description = "CloudOps security group ID"
  value       = aws_security_group.cloudops_sg.id
}
output "ec2_instance_id" {
  description = "CloudOps EC2 instance ID"
  value       = aws_instance.cloudops_ec2.id
}

output "ec2_public_ip" {
  description = "CloudOps EC2 public IP"
  value       = aws_instance.cloudops_ec2.public_ip
}
output "ec2_key_name" {
  description = "CloudOps EC2 SSH key pair name"
  value       = aws_key_pair.cloudops_key.key_name
}
