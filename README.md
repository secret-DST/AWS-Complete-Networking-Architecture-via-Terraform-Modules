# AWS-Complete-Networking-Architecture-via-Terraform-Modules
# AWS Networking Architecture with Terraform Modules

## Architecture
<img width="1102" height="502" alt="model-arch" src="https://github.com/user-attachments/assets/071486db-69fc-4f9f-a0d9-0ecf8acb8e77" />

## Overview

This project demonstrates how to build a modular AWS networking and application infrastructure using **Terraform**.

The infrastructure follows a multi-tier architecture, separating public-facing resources from private application servers. It uses reusable Terraform modules to make the configuration easier to maintain, scale, and manage.

The project includes a custom VPC, public and private subnets, internet connectivity, security groups, EC2 instances, a Bastion host, and an Application Load Balancer (ALB).

The infrastructure is deployed in the AWS `eu-west-2` (London) region.

### Mermaid Diagram

```mermaid
flowchart TB
    Internet((Internet))

    Internet --> ALB

    subgraph AWS["AWS Cloud - eu-west-2"]
        subgraph VPC["Custom VPC"]
            subgraph Public["Public Subnets"]
                IGW["Internet Gateway"]
                ALB["Application Load Balancer"]
                Bastion["Bastion Host"]
            end

            subgraph Private["Private Subnets"]
                APP1["Private App Server 1"]
                APP2["Private App Server 2"]
            end

            ALB --> APP1
            ALB --> APP2
            Bastion -. "SSH Access" .-> APP1
            Bastion -. "SSH Access" .-> APP2
        end
    end

    IGW <--> Internet
```

### Traffic Flow

- Internet traffic reaches the Application Load Balancer through the public subnets.
- The ALB distributes incoming HTTP requests across the private application servers.
- The private application servers are not directly accessible from the internet.
- Administrative SSH access to private instances is managed through the Bastion host.
- Security groups restrict traffic between infrastructure components.

## AWS Resources

| Resource | Purpose |
|---|---|
| VPC | Provides an isolated network |
| Public Subnets | Host internet-facing resources |
| Private Subnets | Host application servers |
| Internet Gateway | Provides internet connectivity |
| Route Tables | Control network traffic routing |
| NAT Gateway | Provides outbound internet access for private resources, if configured |
| Security Groups | Control inbound and outbound traffic |
| Bastion Host | Provides secure administrative access |
| EC2 Instances | Host the application |
| Application Load Balancer | Distributes HTTP traffic across application servers |

## Terraform Module Structure

The project is organised into reusable modules:

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
│
└── modules/
    ├── vpc/
    ├── subnets/
    ├── networking/
    ├── securitygroups/
    ├── ec2/
    ├── bastion/
    └── alb/
```

Each module is responsible for provisioning a specific part of the infrastructure, keeping the root configuration clean and manageable.

## Prerequisites

Before deploying, ensure you have:

- An AWS account.
- AWS CLI installed and configured.
- Terraform installed.
- Git installed.
- Appropriate AWS IAM permissions.

## Deployment

Clone the repository:

```bash
git clone https://github.com/secret-DST/AWS-Complete-Networking-Architecture-via-Terraform-Modules.git

cd AWS-Complete-Networking-Architecture-via-Terraform-Modules
```
## Terraform Commannds

- terraform init - Prepares the environment to use terraform, downloads dependencies and initialises backend.
- terraform validate - Confirms syntax is valid.
- terraform fmt -recursive - Formats code in parent and child directories.
- terraform plan - Shows preview of infrastructure additions, modifications and removals.
- terraform apply - Applies the plan (infrastructure changes) to replicate terraform code in target cloud provider(real-world).
- terraform destroy - Removes/ destroys any infrastructure managed by terraform configuration.

**Note:** Configure your AWS credentials and required Terraform variables before deployment. Review the plan carefully, as AWS resources such as NAT Gateways, EC2 instances and load balancers can incur costs.

## Network Access and Security

The infrastructure uses a **public and private subnet architecture** to separate internet-facing resources from internal application infrastructure.

### Public Subnets

The public subnets are designed to host resources that require internet connectivity.

- **Application Load Balancer (ALB):** Deployed across two public subnets in different Availability Zones to provide a single public entry point for application traffic.
- **Bastion Host:** Provides administrators with controlled SSH access to instances in the private subnets.

Ordinary users access the application through the ALB using its public DNS name. They do not need direct access to the EC2 instances.

### Private Subnets

The private subnets host the application servers, which are not directly accessible from the internet.

- **App Server 1:** Deployed in the first private subnet.
- **App Server 2:** Deployed in the second private subnet, ideally in a separate Availability Zone.

The ALB forwards incoming HTTP requests to healthy application server instances through the target group.

### Access Control

Security groups enforce communication between infrastructure components:

| Resource | Access |
|---|---|
| Application Load Balancer | HTTP/HTTPS from the internet |
| Bastion Host | SSH from an authorised administrator IP |
| Private App Servers | HTTP from the ALB security group |
| Private App Servers (SSH) | SSH from the Bastion security group |

### Traffic Flow

1. Ordinary users connect to the public Application Load Balancer.
2. The ALB forwards requests to healthy application servers in the private subnets.
3. Application servers respond through the ALB.
4. Administrators connect to the Bastion host using SSH.
5. The Bastion host provides controlled SSH access to private application servers.

This architecture reduces the public attack surface, isolates application workloads and provides a foundation for scaling and high availability.

## Key Learning Objectives

This project demonstrates practical experience with:

- Building AWS infrastructure using Terraform.
- Designing modular and reusable Terraform configurations.
- Implementing public and private network segmentation.
- Configuring route tables and internet connectivity.
- Applying security group rules and network access restrictions.
- Deploying EC2 instances across Availability Zones.
- Configuring a Bastion host for private instance access.
- Using an Application Load Balancer to distribute application traffic.
- Managing Terraform variables, outputs and module dependencies.

## Future Improvements

Potential enhancements include:

- Implement HTTPS using ACM certificates.
- Configure Auto Scaling Groups.
- Add CloudWatch monitoring and alarms.
- Introduce remote Terraform state management using S3 and state locking.
- Implement CI/CD using GitHub Actions.

## Author

Created as a hands-on AWS and Terraform infrastructure project, focused on modular design, networking, security and scalability.
