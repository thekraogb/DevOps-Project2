variable "location" {
  default = "UAE North"
}

variable "prefix" {
  default = "group2"
}

variable "subscription_id" {
  description = "Azure subscription for bootstrap resources"
  type        = string
}
