# ----------------------------
# Resource Group Variables
# ----------------------------
variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region to deploy resources"
  type        = string
}

# ----------------------------
# Storage Account Variables
# ----------------------------
variable "storage_account_name" {
  description = "Name of the Azure Storage Account (must be globally unique)"
  type        = string
}

# ----------------------------
# App Service Plan Variables
# ----------------------------
variable "app_service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

# ----------------------------
# Web App Variables
# ----------------------------
variable "web_app_name" {
  description = "Name of the Azure Web App"
  type        = string
}

