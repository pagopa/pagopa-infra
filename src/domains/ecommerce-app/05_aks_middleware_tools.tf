module "aks_middleware" {
  source = "../../aks_middleware"

  namespace       = kubernetes_namespace.namespace.metadata[0].name
  location_string = var.location_string

  kv_secret_name_for_application_insights_connection_string = "applicationinsights-connection-string"
  keyvault_name                                             = data.azurerm_key_vault.kv.name
  keyvault_tenant_id                                        = data.azurerm_client_config.current.tenant_id

  application_insights_resource_group = data.azurerm_resource_group.monitor_rg.name
  application_insights_id             = data.azurerm_application_insights.application_insights.id
  application_insights_action_group_ids = [
    data.azurerm_monitor_action_group.slack.id,
    data.azurerm_monitor_action_group.email.id
  ]

  workload_identity_service_account_name = module.workload_identity.workload_identity_service_account_name
  workload_identity_client_id            = module.workload_identity.workload_identity_client_id

  certificates = merge(
    {
      nginx = {
        https_endpoint   = local.ecommerce_hostname
        alert_name       = local.ecommerce_hostname
        alert_enabled    = true
        certificate_name = replace(local.ecommerce_hostname, ".", "-")
        namespace        = var.domain
        release_name     = "cert-mounter-blueprint"
      }
    },
    var.env != "prod" ? {
      haproxy = {
        https_endpoint   = local.haproxy_ecommerce_hostname
        alert_name       = local.haproxy_ecommerce_hostname
        alert_enabled    = true
        certificate_name = replace(local.haproxy_ecommerce_hostname, ".", "-")
        namespace        = var.domain
        release_name     = "cert-mounter-haproxy"
      }
    } : {}
  )

  depends_on = [module.workload_identity]
}

# --- Temporary moved resources to aks_middleware module, to be removed after migration to v4 of aks_middleware module
moved {
  from = module.tls_checker.helm_release.helm_this[0]
  to   = module.aks_middleware.module.aks_middleware.helm_release.helm_tls_checker_this["nginx"]
}

moved {
  from = module.tls_checker.azurerm_monitor_metric_alert.alert_this
  to   = module.aks_middleware.module.aks_middleware.azurerm_monitor_metric_alert.alert_this["nginx"]
}

moved {
  from = module.cert_mounter.helm_release.cert_mounter
  to   = module.aks_middleware.module.aks_middleware.helm_release.helm_cert_mounter_this["nginx"]
}

moved {
  from = helm_release.reloader
  to   = module.aks_middleware.module.aks_middleware.helm_release.helm_reloader_this
}

moved {
  from = module.cert_mounter_haproxy.helm_release.cert_mounter
  to   = module.aks_middleware.module.aks_middleware.helm_release.helm_cert_mounter_this["haproxy"]
}
