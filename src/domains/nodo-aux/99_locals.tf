locals {
  project          = "${var.prefix}-${var.env_short}-${var.location_short}-${var.domain}"
  product          = "${var.prefix}-${var.env_short}"
  product_location = "${var.prefix}-${var.env_short}-${var.location_short}"

  monitor_action_group_slack_name = "SlackPagoPANODO"
  monitor_action_group_email_name = "PagoPA"
  #
  vnet_name                = "${local.product}-vnet"
  vnet_resource_group_name = "${local.product}-vnet-rg"
  #
  db_resource_group_name = "${local.project}-db-rg"
  #
  aks_name                = "${local.product}-${var.location_short}-${var.instance}-aks"
  aks_resource_group_name = "${local.product}-${var.location_short}-${var.instance}-aks-rg"
  #
  # ingress_hostname       = "${var.location_short}${var.instance}.${var.domain}"
  ingress_haproxy_hostname              = "haproxy.${var.domain}-aux"
  internal_dns_zone_name                = "${var.dns_zone_internal_prefix}.${var.external_domain}"
  internal_dns_zone_resource_group_name = "${local.product}-vnet-rg"

  external_domain = "pagopa.it"
}
