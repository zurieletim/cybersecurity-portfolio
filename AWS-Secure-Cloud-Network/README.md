# Secure AWS Cloud Network

## Project Overview

This hands-on cloud security project demonstrates the design, deployment, configuration and security testing of a segmented network environment using Amazon Web Services (AWS).

The project involved deploying public and private EC2 instances within a custom Virtual Private Cloud (VPC), implementing restricted network access, configuring a bastion host and validating security controls through practical connectivity testing.

## Project Objectives

- Design and deploy a secure AWS network.
- Configure public and private subnets.
- Implement network segmentation and isolation.
- Configure route tables and security groups.
- Establish secure remote access using SSH ProxyJump.
- Test firewall restrictions and internet isolation.
- Develop practical cloud networking and troubleshooting skills.

## Technologies Used

- Amazon Web Services (AWS)
- Amazon VPC
- Amazon EC2
- Internet Gateway
- AWS Security Groups
- Amazon Linux 2023
- SSH and ProxyJump
- TCP/IP
- ICMP
- Linux command-line interface

## Network Architecture

| Component | Configuration |
|---|---|
| AWS Region | Stockholm (eu-north-1) |
| VPC | My-VPC01 |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| Public EC2 | 10.0.1.46 |
| Private EC2 | 10.0.2.87 |
| Internet Gateway | My-IGW01 |
| Public Route Table | Public-RT01 |
| Private Route Table | Private-RT01 |
| Operating System | Amazon Linux 2023 |

## Network Routing

### Public Route Table

| Destination | Target |
|---|---|
| 10.0.0.0/16 | Local |
| 0.0.0.0/0 | Internet Gateway |

### Private Route Table

| Destination | Target |
|---|---|
| 10.0.0.0/16 | Local |

The private subnet was intentionally configured without an internet exit route or NAT Gateway to demonstrate network isolation.

## Security Configuration

### Public Security Group

- SSH access restricted to my authorised public IP address.
- TCP port 22 used for remote administration.
- Public EC2 configured as a bastion host.

### Private Security Group

- SSH access permitted from the public security group.
- ICMP traffic permitted from the public security group for connectivity testing.
- No direct public internet access configured.
- No public IP address assigned to the private EC2 instance.

## Secure Remote Access

SSH ProxyJump was configured to access the private EC2 instance through the public bastion host.

The SSH private key remained on the local workstation rather than being transferred to the bastion host.

The connection was successfully established using:

`ssh aws-private`

## Security Testing and Validation

| Test | Result |
|---|---|
| SSH connection to public EC2 | Passed |
| Public EC2 internet connectivity | Passed |
| Communication between subnets | Passed |
| SSH ProxyJump connectivity | Passed |
| Private EC2 internet isolation | Passed |
| Private EC2 external HTTPS restriction | Passed |
| ICMP restriction after removing inbound rule | Passed |
| SSH connectivity while ICMP was blocked | Passed |
| ICMP connectivity after restoring inbound rule | Passed |

The final internal connectivity test recorded 0% packet loss and an average response time of 0.179 ms.

## Troubleshooting

During the implementation, I encountered and resolved several technical issues:

- Incorrect VPC selection during resource deployment.
- Private IP address assignment errors.
- SSH private key file path errors.
- Incorrect SSH private key permissions.
- Secure access to an EC2 instance without a public IP address.
- ICMP connectivity failure caused by modifying the wrong security group.

These issues were resolved through systematic troubleshooting, configuration verification and repeated connectivity testing.

## Security Principles Demonstrated

- Principle of least privilege
- Network segmentation
- Defence in depth
- Key-based authentication
- Secure remote administration
- Network isolation
- Stateful firewall configuration

## Skills Developed

- AWS cloud infrastructure deployment
- Cloud network architecture
- IP addressing and subnetting
- Routing and network security
- Linux system administration
- Firewall configuration
- SSH authentication
- Network troubleshooting
- Security testing and validation

## Conclusion

This project strengthened my practical understanding of cloud networking and cybersecurity by applying networking and security principles within a real AWS environment.

The successful implementation and testing demonstrated my ability to configure segmented cloud infrastructure, establish secure remote access, troubleshoot connectivity issues and validate network security controls.

This project was completed as a personal hands-on learning and cybersecurity portfolio exercise.
