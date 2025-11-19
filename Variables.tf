# -------- Global Variables -------------

variable "resource_group_name" {
  type    = string
  default = "Keerthi_RG"
}

variable "location" {
  type    = string
  default = "East US"
}

variable "storage_account_name" {
  type    = string
  default = "keerthistorage12345"   # storage account must be unique and lowercase
}

variable "app_service_plan_name" {
  type    = string
  default = "keerthi-appservice-plan"
}

variable "web_app_name" {
  type    = string
  default = "keerthiwebappdemo001"  # must be globally unique
}
