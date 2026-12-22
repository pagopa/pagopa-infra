variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "account_name" {
  type = string
}

variable "database_name" {
  type = string
}

variable "partition_key_path" {
  type = string
}

variable "throughput" {
  type    = number
  default = null
}

variable "default_ttl" {
  type    = number
  default = null
}

variable "unique_key_paths" {
  type    = list(string)
  default = []
}

variable "autoscale_settings" {
  type = object({
    max_throughput = number
  })
  default = null
}

variable "analytical_storage_ttl" {
  type    = number
  default = null
}

variable "partition_key_version" {
  type    = number
  default = null
}
