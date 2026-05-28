# terraform-aws-devops-starter

Production-oriented Terraform repository for building reusable, modular, and multi-environment AWS infrastructure.

This project defines a scalable infrastructure baseline for teams that need operational consistency, environment standardization, and reproducible AWS architecture managed through Terraform.

## Project Overview

`terraform-aws-devops-starter` provides a structured foundation for AWS infrastructure as code using Terraform. It establishes module boundaries, environment entry points, version constraints, and documentation conventions before introducing live cloud resources.

The repository is organized around reusable modules and environment-specific configuration so infrastructure can be expanded in controlled increments while preserving reviewability, repeatability, and separation between shared logic and deployment context.

## Real-World Problems This Project Solves

This repository addresses common operational problems in AWS environments: infrastructure drift, repeated manual configuration, inconsistent development and production environments, security misconfiguration, deployment inconsistency, and limited infrastructure reproducibility. Its module-first structure and environment separation provide a foundation for standardized provisioning, safer change review, stronger governance, and lower operational risk as teams and services scale.

## Detailed Use Cases

See [docs/REAL_WORLD_USE_CASES.md](docs/REAL_WORLD_USE_CASES.md) for detailed operational scenarios and engineering use cases.

## Goals

- Establish a production-oriented Terraform repository structure.
- Support standardized multi-environment infrastructure such as `dev` and `prod`.
- Define reusable AWS infrastructure modules.
- Keep environment configuration separate from shared module logic.
- Support reviewable, version-controlled infrastructure changes.
- Provide a foundation for scalable DevOps and platform engineering workflows.
- Create a cloud governance baseline that can evolve with operational requirements.

## Planned Infrastructure

This repository is structured to support the following AWS infrastructure components:

- VPC with public and private subnets
- Internet Gateway and route tables
- NAT Gateway for private subnet outbound access
- Security groups with least-privilege access rules
- EC2 instances for compute workloads
- Application Load Balancer for public traffic routing
- Environment-specific configuration for development and production
- Remote state backend and state locking
- CI/CD validation workflow for Terraform formatting, validation, and planning

No infrastructure is created yet. The current repository state is scaffolding only.

## Repository Structure

```text
terraform-aws-devops-starter/
|-- environments/
|   |-- dev/
|   `-- prod/
|-- modules/
|   |-- vpc/
|   |-- ec2/
|   |-- security-group/
|   |-- alb/
|   `-- nat-gateway/
|-- docs/
|-- screenshots/
|-- .gitignore
|-- README.md
|-- versions.tf
`-- providers.tf
```

## Folder Structure Explanation

| Path | Purpose |
| --- | --- |
| `environments/` | Contains environment-specific Terraform entry points such as `dev` and `prod`. |
| `environments/dev/` | Intended for development infrastructure configuration and lower-risk validation. |
| `environments/prod/` | Intended for production infrastructure configuration with stricter operational controls. |
| `modules/` | Contains reusable Terraform modules shared across environments. |
| `modules/vpc/` | Planned network foundation module for VPC, subnets, route tables, and gateways. |
| `modules/ec2/` | Planned compute module for EC2 instances and related configuration. |
| `modules/security-group/` | Planned module for reusable network access rules. |
| `modules/alb/` | Planned module for Application Load Balancer resources. |
| `modules/nat-gateway/` | Planned module for managed outbound internet access from private subnets. |
| `docs/` | Design notes, architecture decisions, and operational runbooks. |
| `screenshots/` | Architecture diagrams, Terraform outputs, and implementation screenshots. |
| `versions.tf` | Defines Terraform and provider version constraints for predictable execution. |
| `providers.tf` | Configures the AWS provider and default region. |

## Terraform Best Practices Included

- Version constraints for Terraform and the AWS provider.
- Modular layout with separate folders for each infrastructure concern.
- Environment-first structure for development and production isolation.
- Comments explaining the purpose of scaffolded configuration.
- `.gitignore` rules based on official Terraform recommendations.
- No committed state files, variable secret files, local plans, or CLI-specific files.
- Placeholder modules that define structure before resources are introduced.

## Technologies Used

- Terraform `>= 1.5`
- HashiCorp AWS provider `~> 5.0`
- AWS region `ap-southeast-1`
- Git and GitHub-oriented review workflows
- Infrastructure as Code practices

## Roadmap

- Add remote Terraform state using S3 and DynamoDB state locking.
- Implement the VPC module with public and private subnets.
- Add NAT Gateway support for private subnet egress.
- Build security group modules with controlled ingress and egress rules.
- Add EC2 module with AMI, instance type, IAM role, and user data support.
- Add ALB module with listener and target group configuration.
- Create `dev` and `prod` environment root modules.
- Add GitHub Actions for `terraform fmt`, `terraform validate`, and plan checks.
- Add architecture diagrams and screenshots.
- Add documentation for deployment, teardown, and cost awareness.

## Status

Current status: infrastructure scaffold initialized.

The project currently contains the repository structure, root Terraform version/provider configuration, placeholder modules, and supporting documentation. It does not create AWS resources yet.

## Future Enhancements

- Remote backend bootstrap process
- IAM role and policy modules
- Auto Scaling Group support
- Route 53 and ACM integration
- CloudWatch logging and alarms
- AWS Systems Manager Session Manager access
- Cost estimation workflow
- Security scanning with tools such as Checkov or tfsec
- Pre-commit hooks for Terraform formatting and validation
- Separate CI/CD workflows for pull requests and protected production applies

## Getting Started

Before adding infrastructure, confirm Terraform and AWS credentials are available:

```bash
terraform version
aws sts get-caller-identity
```

Format Terraform files after each change:

```bash
terraform fmt -recursive
```

The repository is intentionally scaffold-only at this stage. Add infrastructure module by module and validate each environment independently before promoting changes.
