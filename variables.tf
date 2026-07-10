variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
  sensitive   = true
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
  default     = "rg-aks-terraform-project"
}

variable "location" {
  description = "Azure region for the resources."
  type        = string
  default     = "centralus"
}

variable "aks_cluster_name" {
  description = "Name of the AKS cluster."
  type        = string
  default     = "aks-terraform-project"
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster."
  type        = string
  default     = "aksterraformproject"
}

variable "admin_username" {
  description = "Administrator username for the Linux nodes."
  type        = string
  default     = "azureuser"
}

variable "node_vm_size" {
  description = "Virtual machine size for the AKS node pool."
  type        = string
  default     = "Standard_D4s_v7"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key."
  type        = string
  default     = "./.ssh/aks_node_key.pub"
}
