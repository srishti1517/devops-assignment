variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "devops-assignment-rg"
}

variable "aks_name" {
  description = "AKS cluster name"
  type        = string
  default     = "devops-assignment-aks"
}

variable "acr_name" {
  description = "ACR name"
  type        = string
  default     = "devopsassignmentacr12345"
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
  default     = "azureuser"
}

variable "public_key_path" {
  description = "SSH public key path"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
