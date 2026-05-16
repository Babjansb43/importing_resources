# AWS Infrastructure Provisioning Using Terraform and Resource Import

## Overview

This project demonstrates how to manage AWS infrastructure using Terraform on Amazon Web Services by combining both automated and manually created resources.

The networking layer of the infrastructure was provisioned directly using Terraform. This includes the VPC, subnets, internet gateway, NAT gateway, and route tables. These resources form the foundational network architecture required for deploying applications in AWS.

Some application-related resources such as EC2 instances, security groups, load balancers, and target groups were initially created manually through the AWS Management Console. Instead of recreating those resources using Terraform, they were imported into Terraform state so that Terraform can manage them going forward.

This project mainly focuses on understanding:

* Infrastructure as Code (IaC)
* AWS networking concepts
* Terraform state management
* Importing existing infrastructure into Terraform
* Transitioning manually created infrastructure into Terraform management

---

# Infrastructure Components

## Networking Resources Created Using Terraform

The following networking resources were provisioned directly through Terraform configuration files:

### VPC

The Virtual Private Cloud acts as an isolated network environment within AWS where all infrastructure resources are deployed.

### Subnets

Public and private subnets were created to separate internet-facing resources from internal resources.

### Internet Gateway

The Internet Gateway enables communication between resources in the VPC and the public internet.

### NAT Gateway

The NAT Gateway allows resources in private subnets to access the internet securely without exposing them publicly.

### Route Tables

Route tables were configured to control network traffic routing between subnets, gateways, and external networks.

---

# Resources Created Manually and Imported

The following resources were initially created manually through the AWS Console:

* EC2 instances
* Security groups
* Load balancer
* Target groups

After creation, these resources were imported into Terraform state. This allows Terraform to recognize and manage already existing infrastructure without recreating it.

The import-related configurations are maintained inside the `import-resources.tf` file.

---

# Purpose of Importing Resources

In real-world environments, infrastructure is often created manually before adopting Terraform. Recreating production resources may lead to downtime or configuration issues.

Terraform import helps bring existing resources under Terraform management while preserving the current infrastructure.

By importing resources:

* Existing infrastructure becomes manageable through Terraform
* Infrastructure configuration becomes centralized
* Manual changes can be minimized
* Future modifications become more consistent and trackable

---

# Terraform State Management

Terraform maintains a state file that keeps track of all managed infrastructure resources.

When manually created resources are imported:

* Terraform links the existing AWS resource to the Terraform configuration
* The resource becomes part of Terraform state
* Terraform can monitor configuration drift and future changes

This enables both newly created and imported resources to be managed together as a single infrastructure setup.

---

# Project Objective

The main objective of this project is to demonstrate how Terraform can be used not only for creating new infrastructure but also for managing already existing AWS resources.

This project also highlights a practical migration approach where organizations gradually move from manual cloud provisioning to Infrastructure as Code practices.

---

# Technologies Used

* Terraform
* Amazon Web Services
* VPC
* EC2
* Security Groups
* Load Balancer
* Target Groups
* NAT Gateway
* Route Tables

---

# Conclusion

This project provides hands-on experience with AWS infrastructure provisioning and Terraform resource management. It demonstrates how Terraform can manage both newly created and pre-existing AWS resources within a unified Infrastructure as Code workflow.
