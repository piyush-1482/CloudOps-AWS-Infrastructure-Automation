# CloudOps — AWS Infrastructure Automation & Monitoring

A hands-on DevOps project demonstrating AWS infrastructure provisioning with Terraform, server configuration with Ansible, and server monitoring using Prometheus and Node Exporter.

## Project Overview

CloudOps automates the setup and configuration of an AWS EC2 server and monitors its system health.

The project demonstrates how Infrastructure as Code, configuration management, monitoring, and CI validation can work together in a simple cloud environment.

## Architecture

1. **Terraform** provisions AWS infrastructure.
2. **AWS EC2** hosts the application server.
3. **Ansible** installs and configures Nginx and deploys a welcome page.
4. **Prometheus** collects monitoring metrics.
5. **Node Exporter** exposes Linux system metrics to Prometheus.
6. **GitHub Actions** automatically validates Terraform configuration on pushes and pull requests.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud | AWS EC2, VPC, Subnets, Internet Gateway, Security Groups |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Operating System | Amazon Linux 2023 |
| Web Server | Nginx |
| Monitoring | Prometheus, Node Exporter |
| CI | GitHub Actions |
| Version Control | Git, GitHub |
| Scripting | Bash |

## Project Structure

```text
CloudOps-AWS-Infrastructure-Automation/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── ansible/
│   ├── inventory.ini.example
│   └── playbook.yml
├── monitoring/
│   └── prometheus.yml
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── terraform.tfvars.example
│   └── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## AWS Infrastructure with Terraform

Terraform provisions:

- Custom AWS VPC.
- Public subnet.
- Internet Gateway.
- Route table and route association.
- Security group with restricted SSH access and HTTP access.
- EC2 instance using Amazon Linux 2023.

The EC2 instance uses a low-cost `t3.micro` configuration.

### Terraform Commands

```bash
cd terraform

terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Review the plan carefully before applying infrastructure changes:

```bash
terraform apply
```

## Server Configuration with Ansible

Ansible connects to the EC2 instance over SSH and performs the following tasks:

- Installs Nginx.
- Starts and enables the Nginx service.
- Deploys a custom CloudOps welcome page.

### Configure Ansible

Create your local inventory:

```bash
cp ansible/inventory.ini.example ansible/inventory.ini
```

Update the EC2 public IP address and SSH private-key path in `ansible/inventory.ini`.

Test connectivity:

```bash
ansible cloudops -i ansible/inventory.ini -m ping
```

Run the playbook:

```bash
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
```

## Monitoring with Prometheus and Node Exporter

The EC2 server is configured with:

- **Node Exporter:** Collects Linux system metrics such as CPU, memory, disk, and network statistics.
- **Prometheus:** Scrapes and stores metrics from Node Exporter and its own server.

Prometheus uses a 15-second scrape interval.

### Monitoring Endpoints

| Service | Endpoint |
|---|---|
| Prometheus | `http://localhost:9090` |
| Node Exporter | `http://localhost:9100/metrics` |
| Nginx | `http://EC2_PUBLIC_IP` |

Prometheus is configured to listen on localhost only. Monitoring ports are not exposed publicly through the security group.

### Example Prometheus Queries

CPU usage:

```promql
100 - (avg by(instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)
```

Memory usage:

```promql
(1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) * 100
```

Disk usage:

```promql
(1 - (node_filesystem_avail_bytes{mountpoint="/",fstype!="rootfs"} / node_filesystem_size_bytes{mountpoint="/",fstype!="rootfs"})) * 100
```

## GitHub Actions — Terraform CI

The GitHub Actions workflow runs on pushes and pull requests targeting the `main` branch.

It performs:

1. Repository checkout.
2. Temporary SSH key generation for Terraform validation.
3. Terraform setup.
4. Terraform formatting check.
5. Terraform initialization.
6. Terraform configuration validation.

The workflow validates Terraform configuration only. It does not automatically provision or modify AWS infrastructure.

## Security Practices

- SSH access is restricted to the administrator's public IP address.
- HTTP access is allowed for the Nginx welcome page.
- Prometheus listens on localhost.
- Monitoring ports are not publicly exposed.
- Terraform state files, actual `.tfvars` files, private keys, and local Ansible inventory are excluded from Git.

## Cost Considerations

The project uses a small EC2 instance and a basic VPC architecture to keep the environment relatively inexpensive.

No EKS cluster or NAT Gateway is used.

**Note:** AWS resources can incur charges depending on usage and region. Review and remove resources when they are no longer needed.

## Learning Outcomes

Through this project, I practiced:

- Provisioning cloud infrastructure using Terraform.
- Managing Linux servers using Ansible.
- Configuring and operating Nginx.
- Setting up Prometheus and Node Exporter.
- Writing GitHub Actions workflows for Terraform validation.
- Managing infrastructure code using Git and GitHub.
- Troubleshooting SSH connectivity, AWS security groups, and infrastructure drift.

---

**Project:** CloudOps — AWS Infrastructure Automation & Monitoring  
**Repository:** [CloudOps-AWS-Infrastructure-Automation](https://github.com/piyush-1482/CloudOps-AWS-Infrastructure-Automation)
