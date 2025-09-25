output "aws_vm_ip" {
  description = "AWS EC2 Public IP"
  value       = module.aws_vm.aws_instance_public_ip
}

output "azure_vm_ip" {
  description = "Azure VM Public IP"
  value       = module.azure_vm.azure_vm_public_ip
}
