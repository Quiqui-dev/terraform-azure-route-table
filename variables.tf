variable "platform_name" {
  type        = string
  nullable    = false
  description = "the name of the platform for this service"
}

variable "service_name" {
  type        = string
  nullable    = false
  description = "the friendly name of this service"
}

variable "environment" {
  type        = string
  nullable    = false
  description = "which environment is being deployed"
  validation {
    condition     = can(regex("[a-z0-9][a-z0-9][a-z0-9]", var.environment))
    error_message = "environment value must be 3 lower case letters or numbers"
  }
}

variable "region" {
  type        = string
  nullable    = false
  description = "The azure region where the rg will be deployed"
}

variable "instance_number" {
  type        = string
  nullable    = false
  description = "user defined, instance number of the environment - 001, 005, 010, etc."
  default     = "001"
}

variable "environment_version" {
  type        = string
  nullable    = false
  default     = "1.00"
  description = "value"
}

variable "persistent_tags" {
  type        = map(string)
  nullable    = false
  description = "A map of tags to be applied to the resource"
}

variable "use_name_override" {
  type        = bool
  nullable    = false
  default     = false
  description = "should the module take a user provided name rather than generating it from the provided variables"
}

variable "name_override" {
  type        = string
  nullable    = true
  default     = null
  description = "the override name to use rather than the module generated naming"
}

variable "resource_group_name" {
  type        = string
  nullable    = false
  description = "The name of the resource group to create the vnet in"
  validation {
    condition     = try(trimspace(var.resource_group_name) != "", false)
    error_message = "resource group name must not be empty"
  }
}
