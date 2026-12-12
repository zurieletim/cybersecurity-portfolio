output "public_ip" {
  description = "Public EC2 IP address"
  value       = aws_instance.public.public_ip
}

output "private_ip" {
  description = "Private EC2 IP address"
  value       = aws_instance.private.private_ip
}
