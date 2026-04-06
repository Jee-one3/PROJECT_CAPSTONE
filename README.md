# Scalable & Secure AWS Infrastructure Using Terraform (Industry Standards) 
### Capstone Project - Phase 1

## Objective

The goal of this project was to gain hands-on experience of building and managing cloud infrastructure using Terraform (IaC) with the same architectural patterns, automation discipline and reliability used by modern real-world teams.

---

## Overview

This project demonstrates a **production-grade AWS infrastructure** built entirely using **Terraform (Infrastructure as Code)**.

The architecture follows real-world cloud best practices, including:

- Public & Private subnet separation  
- Application Load Balancer (ALB)  
- EC2 hosted in a private subnet  
- NAT Gateway 
- Remote Terraform state (S3 backend)  
- Multi-environment setup (dev / prod)

---

## Architecture

![Architecture Diagram](./aws_terraform_architecture.png)

### High-Level Design

- **Internet → ALB (Public Subnet) → EC2 (Private Subnet)**
- EC2 has **no public IP**
- Outbound traffic routed via **NAT Gateway**
- Internet access controlled using **Security Groups**
- Infrastructure provisioned using **Terraform modules**

---

## Tech Stack

- **AWS** (VPC, EC2, ALB, NAT Gateway, Route Tables, IGW)
- **Terraform**
- **Infrastructure as Code (IaC)**
- **Remote State (S3)**
- Modular Terraform architecture

---

## Project Structure

![Structure](./aws_terraform_architecture.png)

---

## What This Project Demonstrates

- I designed and provisioned a complete AWS infrastructure using modular Terraform configurations, enabling reproducible, version-controlled and environment-specific deployments.

- Implemented proper network segmentation with public and private subnets, Internet Gateway, NAT Gateway and controlled routing to ensure security and traffic isolation.

- Configured an Application Load Balancer to handle inbound traffic, ensuring EC2 instances remain private while maintaining high availability patterns used in real-world systems.

- Structured separate dev and prod environments with isolated state files using an S3 backend, reflecting enterprise-level Terraform workflow and infrastructure separation. 

---

## Limitations

- Currently the infrastructure is limiting horizontal scalability without auto-scaling or multi-AZ redundancy.

- Infrastructure changes are applied manually without CI/CD automation, which reduces deployment efficiency and auditability.

---

## Future Improvements
- **CI/CD Automation for Terraform -**
Integrate a CI/CD pipeline (e.g Jenkins) to automate terraform plan and terraform apply, introducing approval gates and automated validation.

- **Containerization & Orchestration -**
Migrate the application workload to Docker containers and deploy using Kubernetes (EKS), enabling scalability, resilience and modern cloud-native architecture.
