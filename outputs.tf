output "public_ip" {
  value = aws_instance.developer_vm.public_ip
}

output "instance_id" {
  value = aws_instance.developer_vm.id
}