# AWS Network Infrastructure with CloudFormation

## 📌 Project Overview
This project demonstrates how to build a **secure AWS network infrastructure** using **AWS CloudFormation (YAML)**.

The goal of this project is to design a **custom VPC** with **public and private subnets**, following AWS networking best practices and Infrastructure as Code (IaC) principles.

All resources are created using **a single CloudFormation template**.

---

## 🏗 Architecture Design
The architecture includes:

- Custom Virtual Private Cloud (VPC)
- 3 Public Subnets
- 3 Private Subnets
- Internet Gateway (IGW)
- NAT Gateway with Elastic IP
- Public Route Table
- Custom Route Tables for Private Subnets

A workflow / architecture diagram is included to explain the network flow.

---

## 🌐 Network Flow Explanation
![AWS Network Infrastructure Workflow](./workflow-diagram.png)

### Public Subnets
- Connected to the **Internet Gateway (IGW)**
- Allow inbound and outbound internet access
- Suitable for public-facing resources (e.g. bastion host, load balancer)

### Private Subnets
- **No direct internet access**
- Outbound internet access is provided through a **NAT Gateway**
- Each private subnet uses a **custom route table**
- Improves security by isolating private resources

---

## 🔐 Security Design
- Internet Gateway is attached to the VPC
- NAT Gateway is deployed in a public subnet
- Private subnets route outbound traffic through the NAT Gateway
- Prevents inbound internet traffic to private resources

---

## 🛠 Technologies Used
- AWS CloudFormation (YAML)
- Amazon VPC
- Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
