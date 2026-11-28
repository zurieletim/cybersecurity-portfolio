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
```mermaid
flowchart TD
    A["Administrator - MacBook"] -->|"SSH TCP 22"| B["Internet Gateway - My-IGW01"]

    subgraph AWS["AWS Cloud - Stockholm eu-north-1"]
        subgraph VPC["My-VPC01 - 10.0.0.0/16"]
            subgraph PUB["Public Subnet - 10.0.1.0/24"]
                C["Public Route Table"]
                D["Public EC2 - Bastion Host<br/>10.0.1.46"]
                E["Public-SG01<br/>SSH from authorised IP"]
                C --> D
                E -.- D
            end

            subgraph PRIV["Private Subnet - 10.0.2.0/24"]
                F["Private Route Table<br/>Local Route Only"]
                G["Private EC2<br/>10.0.2.87<br/>No Public IP"]
                H["Private-SG01<br/>SSH and ICMP from Public-SG01"]
                F --> G
                H -.- G
            end

            D -->|"SSH ProxyJump - TCP 22"| G
            D -->|"ICMP - Internal Ping"| G
        end
    end

    B --> C
    G -.->|"No Internet Exit Route"| I["Internet Access Blocked"]

    style PUB fill:#e8f5e9,stroke:#2e7d32,color:#000
    style PRIV fill:#e3f2fd,stroke:#1565c0,color:#000
    style VPC fill:#fff8e1,stroke:#ef6c00,color:#000
    style D fill:#ffcc80,stroke:#ef6c00,color:#000
    style G fill:#ffcc80,stroke:#ef6c00,color:#000
    style I fill:#ffebee,stroke:#c62828,color:#000
```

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


## Project Evidence

The following screenshots demonstrate the successful deployment, configuration, troubleshooting and security testing of the AWS cloud network.

### 1. Network Infrastructure

| Evidence | Description |
|---|---|
| [VPC Configuration](screenshots/01-vpc-config.png) | Custom Virtual Private Cloud configuration |
| [VPC Resource Map](screenshots/02-resource-map.png) | Public and private network architecture |
| [Private Route Table](screenshots/03-privateRT.png) | Internal network routing and internet isolation |
| [Public Route Table](screenshots/04-publicRT.png) | Internet gateway and local routing configuration |
| [EC2 Instances](screenshots/05-ec2-instance.png) | Successful deployment of public and private servers |

### 2. Network Security

| Evidence | Description |
|---|---|
| [Public Security Group](screenshots/06-public-security-group.png) | Restricted administrative SSH access |
| [Private Security Group](screenshots/07-private-security-group.png) | Controlled internal server access |

### 3. Connectivity and Secure Remote Access

| Evidence | Description |
|---|---|
| [Public EC2 SSH Access](screenshots/08-ssh-public-ec2.png) | Successful remote Linux administration |
| [Public Internet Connectivity](screenshots/09-public-internet-connectivity.png) | Successful ICMP and HTTPS connectivity |
| [SSH ProxyJump](screenshots/10-ssh-proxyjump.png) | Secure access to the private server through the bastion host |
| [Private Internet Isolation](screenshots/11-private-internet-isolation.png) | Validation of restricted internet connectivity |

### 4. Security Control Testing

| Evidence | Description |
|---|---|
| [ICMP Rule Removed](screenshots/12a-icmp-rule-removed.png) | Removal of the inbound ICMP permission |
| [ICMP Traffic Blocked](screenshots/12b-icmp-blocked.png) | Validation of firewall restrictions |
| [SSH While ICMP Blocked](screenshots/13-ssh-while-icmp-blocked.png) | Confirmation that authorised SSH access remained available |
| [ICMP Connectivity Restored](screenshots/14-icmp-restored.png) | Successful restoration of permitted network traffic |

### Security Testing Results

| Security Test | Expected Result | Actual Result | Status |
|---|---|---|---|
| Public EC2 internet access | Allowed | Successful | PASS |
| Private EC2 internet access | Blocked | Connection timed out | PASS |
| SSH through bastion host | Allowed | Successful | PASS |
| ICMP with inbound rule removed | Blocked | 100% packet loss | PASS |
| SSH while ICMP is blocked | Allowed | Successful | PASS |
| ICMP after rule restoration | Allowed | 0% packet loss | PASS |

[View all project screenshots](screenshots/)


## Conclusion

This project strengthened my practical understanding of cloud networking and cybersecurity by applying networking and security principles within a real AWS environment.

The successful implementation and testing demonstrated my ability to configure segmented cloud infrastructure, establish secure remote access, troubleshoot connectivity issues and validate network security controls.

This project was completed as a personal hands-on learning and cybersecurity portfolio exercise.
