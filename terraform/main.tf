
# CloudOps VPC
resource "aws_vpc" "cloudops_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = "dev"
    Project     = var.project_name
  }
}

# Public Subnet
resource "aws_subnet" "cloudops_public_subnet" {
  vpc_id                  = aws_vpc.cloudops_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name        = "${var.project_name}-public-subnet"
    Environment = "dev"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "cloudops_igw" {
  vpc_id = aws_vpc.cloudops_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

# Public Route Table
resource "aws_route_table" "cloudops_public_rt" {
  vpc_id = aws_vpc.cloudops_vpc.id

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

# Route internet traffic through the Internet Gateway
resource "aws_route" "cloudops_internet_route" {
  route_table_id         = aws_route_table.cloudops_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.cloudops_igw.id
}

# Associate route table with public subnet
resource "aws_route_table_association" "cloudops_public_rta" {
  subnet_id      = aws_subnet.cloudops_public_subnet.id
  route_table_id = aws_route_table.cloudops_public_rt.id
}

# Latest Amazon Linux 2023 AMI
# Existing Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  owners = ["amazon"]

  filter {
    name   = "image-id"
    values = ["ami-0717b6e82876e98bf"]
  }
}
# CloudOps Security Group
resource "aws_security_group" "cloudops_sg" {
  name        = "${var.project_name}-sg"
  description = "Security group for CloudOps EC2 instance"
  vpc_id      = aws_vpc.cloudops_vpc.id

  ingress {
    description = "SSH access from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }

  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-sg"
    Project = var.project_name
  }
}
# CloudOps SSH Key Pair
resource "aws_key_pair" "cloudops_key" {
  key_name   = var.key_name
  public_key = file(pathexpand("~/.ssh/cloudops-deploy.pub"))

  tags = {
    Name    = "${var.project_name}-key"
    Project = var.project_name
  }
}
# CloudOps EC2 Instance
resource "aws_instance" "cloudops_ec2" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.cloudops_key.key_name
  subnet_id                   = aws_subnet.cloudops_public_subnet.id
  vpc_security_group_ids      = [aws_security_group.cloudops_sg.id]
  associate_public_ip_address = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.project_name}-ec2"
    Environment = "dev"
    Project     = var.project_name
  }
}
