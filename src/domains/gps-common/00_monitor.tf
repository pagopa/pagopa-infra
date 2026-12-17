## Alert
#
# This alert cover two error cases:
# 1. PaymentOption is not found after calling service.gpd.host
# 2. Receipt is not in eligible because PaymentsOption and Receipt are not coherent each other
#
resource "azurerm_monitor_scheduled_query_rules_alert" "payments_gpd_inconsistency_error" {
  count = var.env_short == "p" ? 1 : 0

  name                = format("%s-gpd-payments-api-alert", var.env_short)
  resource_group_name = azurerm_resource_group.gps_rg.name
  location            = var.location

  action {
    action_group           = [data.azurerm_monitor_action_group.email.id, data.azurerm_monitor_action_group.slack.id]
    email_subject          = "[Payments] call GPD payment position error"
    custom_webhook_payload = "{}"
  }
  data_source_id = data.azurerm_application_insights.application_insights.id
  description    = "Payments API Call Error"
  enabled        = true
  query = format(<<-QUERY
  traces
    | where cloud_RoleName == "%s"
    | order by timestamp desc
    | where message contains "[getGPDCheckedReceiptsList] Non-blocking error"
  QUERY
    , format("pagopa-%s-gpd-payments-service", var.env_short) # from HELM's parameter WEBSITE_SITE_NAME
  )
  severity    = 1
  frequency   = 15
  time_window = 15
  trigger {
    operator  = "GreaterThanOrEqual"
    threshold = 1
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_management_single_failure" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-management-single-failure-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers whenever GPD_LIFECYCLE_MANAGEMENT pipeline fails."

  severity = 3

  frequency   = "PT30M"
  window_size = "PT1H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "PipelineFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 1

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["GPD_LIFECYCLE_MANAGEMENT"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_management_multiple_failures" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-management-multiple-failures-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers when multiple GPD_LIFECYCLE_MANAGEMENT pipelines fail in 6 hours."

  severity = 3

  frequency   = "PT1H"
  window_size = "PT6H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "PipelineFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 5

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["GPD_LIFECYCLE_MANAGEMENT"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.opsgenie[0].id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_script_execution_single_failure" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-script-execution-single-failure-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers whenever GPD_LIFECYCLE_SCRIPT_EXECUTION pipeline fails."

  severity = 3

  window_size = "PT1H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "PipelineFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 1

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["GPD_LIFECYCLE_SCRIPT_EXECUTION"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_script_execution_mark_archived_single_failure" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-script-execution-mark-archived-single-failure-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers whenever Mark_archived_in_online activity fails."

  severity = 2

  window_size = "PT1H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "ActivityFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 1

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["Mark_archived_in_online"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_script_execution_mark_archived_multiple_failures" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-script-execution-mark-archived-multiple-failures-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers when multiple Mark_archived_in_online activities fail in 6 hours."

  severity = 2

  frequency   = "PT1H"
  window_size = "PT6H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "ActivityFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 5

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["Mark_archived_in_online"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.opsgenie[0].id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_script_execution_delete_single_failure" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-script-execution-delete-single-failure-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers whenever Delete_elements_from_online activity fails."

  severity = 2

  window_size = "PT1H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "ActivityFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 1

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["Delete_elements_from_online"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }
}

resource "azurerm_monitor_metric_alert" "pipeline_lifecycle_script_execution_delete_multiple_failures" {
  count = var.env_short == "p" ? 1 : 0

  name                = "pipeline-gpd-lifecycle-script-execution-delete-multiple-failures-alert"
  resource_group_name = azurerm_resource_group.gps_rg.name

  scopes      = [data.azurerm_data_factory.data_factory.id]
  description = "Triggers when multiple Delete_elements_from_online activities fail in 6 hours."

  severity = 2

  frequency   = "PT1H"
  window_size = "PT6H"

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "ActivityFailedRuns"
    aggregation      = "Total"
    operator         = "GreaterThanOrEqual"
    threshold        = 5

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["Delete_elements_from_online"]
    }
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.opsgenie[0].id
  }
}

import {
  to = azurerm_monitor_data_collection_rule.apim_app_dependencies
  id = "/subscriptions/${data.azurerm_subscription.current.subscription_id}/resourceGroups/${var.monitor_resource_group_name}/providers/Microsoft.Insights/dataCollectionRules/${var.prefix}-${var.env_short}-${var.location_short}-core-dcr"
}

resource "azurerm_monitor_data_collection_rule" "apim_app_dependencies" {
  name                = "${var.prefix}-${var.env_short}-${var.location_short}-core-dcr"
  resource_group_name = var.monitor_resource_group_name
  location            = var.location
  kind                = "WorkspaceTransforms"

  destinations {
    log_analytics {
      workspace_resource_id = data.azurerm_log_analytics_workspace.log_analytics.id
      name                  = "${var.prefix}-${var.env_short}-${var.location_short}-core-dcr"
    }
  }

  data_flow {
    streams       = ["Microsoft-Table-AppDependencies"]
    destinations  = ["${var.prefix}-${var.env_short}-${var.location_short}-core-dcr"]
    transform_kql = <<-KQL
      source
      | where not(
          AppRoleName == "${local.product}-apim West Europe"
          and Success == true
          and OperationName in (
            "${var.env_short}-api-gpd-api-v2;rev=1 - createMultiplePositions",
            "${var.env_short}-api-gpd-api-v2;rev=1 - updateMultiplePositions",
            "${var.env_short}-api-gpd-api-v2;rev=1 - reportTransfer",
            "${var.env_short}-api-gpd-payments-soap-api;rev=1 - 648084deed366019b015f1b8",
            "${var.env_short}-api-gpd-api-v1;rev=1 - payPaymentOption",
            "${var.prefix}-${var.env_short}-debt-positions-service-api-v1;rev=1 - deletePosition",
            "${var.prefix}-${var.env_short}-checkout-ec-api-v1;rev=1 - PostCarts",
            "${var.prefix}-${var.env_short}-${var.location_short}-ecommerce-ecommerce-io-api-v2;rev=1 - getUserLastPaymentMethodUsed",
            "${var.prefix}-${var.env_short}-${var.location_short}-ecommerce-ecommerce-checkout-api-v1;rev=1 - getPaymentRequestInfo",
            "GenerateCartReceiptProcess",
            "${var.prefix}-${var.env_short}-debt-positions-for-aca-service-api-v1;rev=1 - getOrganizationDebtPositionByIUPD",
            "${var.prefix}-${var.env_short}-${var.location_short}-fdr-fdr-service-api-psp-v1;rev=1 - IPspsController_deleteExistingFlow"
            "pagopa-${var.env_short}-weu-aca-api-v1;rev=1 - newDebtPosition"
          )
        )
    KQL
  }


}
