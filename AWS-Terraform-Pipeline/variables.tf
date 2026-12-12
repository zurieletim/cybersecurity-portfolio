variable "my_ip" {
  description = "My public IP address for SSH access"
  type        = string
}
variable "key_name" {
  description = "AWS EC2 SSH key pair"
  type        = string
}
