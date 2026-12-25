variable "env" {
  type        = string
  description = "dev or prod"

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "Must be dev or prod."
  }
}

variable "owner" {
  type        = string
  description = "My name in lowercase"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "wing_name" {
  type        = string
  description = "Wing name"
}

variable "guests" {
  type        = list(string)
  description = "At least 3 guests"

  validation {
    condition     = length(var.guests) >= 3
    error_message = "Add at least 3 guests."
  }
}

variable "replication_type" {
  type        = string
  description = "LRS, ZRS, or GRS"
  default     = "LRS"
}

variable "check_in_time" {
  type        = string
  description = "Check-in time on the page"
  default     = "14:00"
}
