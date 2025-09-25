# -------------------------
# AWS Module
# -------------------------
module "aws_vm" {
  source         = "./modules/aws_vm"
  providers      = { aws = aws }
  environment    = var.environment
  instance_type  = var.aws_instance_type
}

# -------------------------
# Azure Module
# -------------------------
module "azure_vm" {
  source      = "./modules/azure_vm"
  providers   = { azurerm = azure }
  environment = var.environment
  vm_size     = var.azure_vm_size
}
