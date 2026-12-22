variable "location" {
  type = string
}

variable "name" {
  type = string
}

variable "domain" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "offer_type" {
  type    = string
  default = "Standard"
}

variable "kind" {
  type = string
}

variable "enable_free_tier" {
  type    = bool
  default = false
}

variable "enable_automatic_failover" {
  type    = bool
  default = true
}

variable "key_vault_key_id" {
  type    = string
  default = null
}

variable "mongo_server_version" {
  type    = string
  default = null
}

variable "main_geo_location_location" {
  type = string
}

variable "main_geo_location_zone_redundant" {
  type = bool
}

variable "additional_geo_locations" {
  type = list(object({
    location          = string
    failover_priority = number
    zone_redundant    = bool
  }))
  default = []
}

variable "consistency_policy" {
  type = object({
    consistency_level       = string
    max_interval_in_seconds = number
    max_staleness_prefix    = number
  })
}

variable "capabilities" {
  type    = list(string)
  default = []
}

variable "subnet_id" {
  type    = string
  default = null
}

variable "private_dns_zone_sql_ids" {
  type    = list(string)
  default = []
}

variable "private_dns_zone_table_ids" {
  type    = list(string)
  default = []
}

variable "private_dns_zone_mongo_ids" {
  type    = list(string)
  default = []
}

variable "private_dns_zone_cassandra_ids" {
  type    = list(string)
  default = []
}

variable "private_endpoint_enabled" {
  type    = bool
  default = true
}

variable "private_endpoint_sql_name" {
  type    = string
  default = null
}

variable "private_service_connection_sql_name" {
  type    = string
  default = null
}

variable "private_endpoint_mongo_name" {
  type    = string
  default = null
}

variable "private_service_connection_mongo_name" {
  type    = string
  default = null
}

variable "private_endpoint_cassandra_name" {
  type    = string
  default = null
}

variable "private_service_connection_cassandra_name" {
  type    = string
  default = null
}

variable "private_endpoint_table_name" {
  type    = string
  default = null
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

variable "is_virtual_network_filter_enabled" {
  type    = bool
  default = true
}

variable "allowed_virtual_network_subnet_ids" {
  type    = list(string)
  default = []
}

variable "ip_range" {
  type    = string
  default = null
}

variable "backup_continuous_enabled" {
  type    = bool
  default = true
}

variable "backup_periodic_enabled" {
  type = object({
    interval_in_minutes = string
    retention_in_hours  = string
    storage_redundancy  = string
  })
  default = null
}

variable "analytical_storage_enabled" {
  type    = bool
  default = false
}

variable "tags" {
  type = map(any)
}

variable "enable_provisioned_throughput_exceeded_alert" {
  type    = bool
  default = true
}

variable "provisioned_throughput_exceeded_threshold" {
  type    = number
  default = 0
}

variable "action" {
  type = set(object({
    action_group_id    = string
    webhook_properties = map(string)
  }))
  default = []
}
