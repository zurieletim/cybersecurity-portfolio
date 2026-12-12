# Public security group
resource "aws_security_group" "public" {
  name        = "Terraform-Public-SG"
  description = "Security group for bastion host"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "Terraform-Public-SG"
  }
}

# Private security group
resource "aws_security_group" "private" {
  name        = "Terraform-Private-SG"
  description = "Security group for private server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "Terraform-Private-SG"
  }
}

# Allow SSH from my public IP
resource "aws_vpc_security_group_ingress_rule" "public_ssh" {
  security_group_id = aws_security_group.public.id
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

# Allow SSH from the public security group
resource "aws_vpc_security_group_ingress_rule" "private_ssh" {
  security_group_id            = aws_security_group.private.id
  referenced_security_group_id = aws_security_group.public.id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}

# Allow outbound traffic from the public server
resource "aws_vpc_security_group_egress_rule" "public_outbound" {
  security_group_id = aws_security_group.public.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
