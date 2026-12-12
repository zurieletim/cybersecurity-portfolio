# AWS Terraform DevSecOps Pipeline

## Project Overview

This project demonstrates the deployment of a secure AWS cloud network using Terraform and the implementation of an automated DevSecOps pipeline using GitHub Actions.

The objective was to gain practical experience in Infrastructure as Code (IaC), cloud security, network segmentation, infrastructure automation and automated security testing.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- GitHub Actions
- Checkov
- Amazon Linux 2023
- SSH and ProxyJump
- AWS IAM
- Amazon S3

## Network Architecture

| Component | Configuration |
|---|---|
| AWS Region | eu-north-1 (Stockholm) |
| VPC | 10.20.0.0/16 |
| Public Subnet | 10.20.1.0/24 |
| Private Subnet | 10.20.2.0/24 |
| Public EC2 | Bastion host |
| Private EC2 | Isolated server |
| Internet Gateway | Public subnet connectivity |
| Remote State | Amazon S3 |

## Architecture Diagram

```mermaid
flowchart TD
    A[Local Machine] -->|SSH| B
    subgraph VPC[AWS VPC - 10.20.0.0/16]
        subgraph Public[Public Subnet]
            B[Bastion EC2]
        end
        subgraph Private[Private Subnet]
            C[Private EC2]
        end
        B -->|SSH ProxyJump| C
    end
    D[Internet Gateway] --- B
    E[Terraform] --> VPC
    E --> F[S3 Remote State]
    G[GitHub Actions] --> H[Terraform Validation]
    G --> I[Checkov Security Scan]
```

## Infrastructure Implementation

- Provisioned AWS infrastructure using Terraform rather than manually creating individual resources.
- Created a VPC with separate public and private subnets.
- Configured an Internet Gateway, route tables and subnet associations.
- Deployed public and private EC2 instances.
- Configured security groups to restrict network access.
- Implemented secure SSH connectivity through a bastion host.
- Migrated Terraform state from local storage to Amazon S3.

## Security Controls

- Restricted public SSH access to an authorised IP address.
- Restricted private EC2 SSH access to the bastion security group.
- Removed direct internet access from the private subnet.
- Enabled EC2 root volume encryption.
- Enforced Instance Metadata Service Version 2 (IMDSv2).
- Configured encrypted Terraform remote state.
- Enabled Terraform state locking.
- Excluded sensitive files from version control using .gitignore.

## Automated DevSecOps Pipeline

GitHub Actions automatically performs the following checks when infrastructure code is updated:

1. Repository checkout.
2. Terraform installation.
3. Terraform formatting checks.
4. Terraform initialisation without backend access.
5. Terraform configuration validation.
6. Checkov static security scanning.

The pipeline does not require AWS credentials because infrastructure validation and static security scanning are performed independently of AWS deployment.

## Testing and Validation

| Test | Result |
|---|---|
| Terraform configuration validation | Passed |
| AWS infrastructure deployment | Passed |
| Public EC2 SSH connectivity | Passed |
| Private EC2 ProxyJump connectivity | Passed |
| Private EC2 outbound HTTPS isolation | Passed |
| S3 remote state migration | Completed |
| GitHub Actions execution | Successful execution |
| Automated Terraform validation | Passed |
| Checkov security scanning | Findings detected |

## Security Findings

The automated Checkov scan successfully identified infrastructure security policy violations, including missing EC2 IAM instance roles.

Security remediation remains a future improvement. The security scanning job is configured to fail when policy violations are detected, rather than silently ignoring them.

## Challenges and Troubleshooting

During implementation, I encountered and resolved several issues:

- Terraform configuration and syntax errors.
- Insufficient AWS IAM permissions.
- Terraform provider compatibility across operating systems.
- Secure connectivity to private EC2 instances.
- GitHub authentication and repository integration.
- AWS Free plan restrictions affecting OIDC authentication.

## Future Improvements

- Implement GitHub OIDC authentication.
- Automate Terraform plan and controlled deployment.
- Investigate and remediate Checkov security findings.
- Implement VPC Flow Logs and centralised monitoring.
- Further restrict outbound security group permissions.
- Introduce additional automated security testing.

## Key Skills Demonstrated

- Infrastructure as Code
- AWS cloud security
- Network segmentation
- Identity and Access Management
- DevSecOps automation
- Infrastructure security testing
- Secure remote administration
- Version control
- Technical troubleshooting
- Security risk identification

## Conclusion

This project demonstrates practical experience in deploying cloud infrastructure through Terraform and integrating automated security checks into a GitHub Actions pipeline.

Infrastructure deployment is currently performed manually, while configuration validation and security scanning are automated.
