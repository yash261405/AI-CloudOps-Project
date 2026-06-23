output "instance_id" {
  value = aws_instance.cloudops_server.id
}
output "instance_public_ip" {
  value = aws_instance.cloudops_server.public_ip
}