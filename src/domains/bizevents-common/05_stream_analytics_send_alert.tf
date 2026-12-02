locals {
  biz_send_filter_stream_alerts = var.env_short == "p" ? {
    runtime-error = {
      description = "Stream Analytics job ${local.project}-evh-stream-send-filter-job reported a runtime error"
      metric_name = "Errors"
      aggregation = "Total"
      threshold   = 0
      jsm         = true
    }
    input-deserialization-error = {
      description = "Stream Analytics job ${local.project}-evh-stream-send-filter-job reported an input deserialization error"
      metric_name = "DeserializationError"
      aggregation = "Total"
      threshold   = 0
      jsm         = true
    }
    data-conversion-error = {
      description = "Stream Analytics job ${local.project}-evh-stream-send-filter-job reported a data conversion error"
      metric_name = "ConversionErrors"
      aggregation = "Total"
      threshold   = 0
      jsm         = true
    }
    output-watermark-delay = {
      description = "Stream Analytics job ${local.project}-evh-stream-send-filter-job output is delayed: events are not reaching the destination Event Hub"
      metric_name = "OutputWatermarkDelaySeconds"
      aggregation = "Maximum"
      threshold   = 300
      jsm         = false
    }
    backlogged-input-events = {
      description = "Stream Analytics job ${local.project}-evh-stream-send-filter-job has backlogged input events: events are not being processed"
      metric_name = "InputEventsSourcesBacklogged"
      aggregation = "Maximum"
      threshold   = 500
      jsm         = false
    }
  } : {}
}

resource "azurerm_monitor_metric_alert" "biz_send_filter_stream" {
  for_each = local.biz_send_filter_stream_alerts

  name                = "${local.project}-evh-stream-send-filter-job-${each.key}"
  resource_group_name = azurerm_resource_group.bizevents_rg.name
  scopes              = [azurerm_stream_analytics_job.biz_send_filter_stream[0].id]
  description         = each.value.description
  severity            = 1
  frequency           = "PT5M"
  window_size         = "PT5M"
  auto_mitigate       = false
  enabled             = true

  # https://learn.microsoft.com/en-us/azure/azure-monitor/reference/supported-metrics/microsoft-streamanalytics-streamingjobs-metrics
  criteria {
    metric_namespace       = "Microsoft.StreamAnalytics/streamingjobs"
    metric_name            = each.value.metric_name
    aggregation            = each.value.aggregation
    operator               = "GreaterThan"
    threshold              = each.value.threshold
    skip_metric_validation = false
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }

  dynamic "action" {
    for_each = can(data.azurerm_monitor_action_group.opsgenie[0]) && each.value.jsm ? [1] : []

    content {
      action_group_id = data.azurerm_monitor_action_group.opsgenie[0].id
    }
  }

  tags = merge(
    module.tag_config.tags,
    {
      workflow = "BIZ-EVENT-TO-SEND"
    }
  )
}

resource "azurerm_monitor_activity_log_alert" "biz_send_filter_stream_stopped" {
  count               = var.env_short == "p" ? 1 : 0
  name                = "${local.project}-evh-stream-send-filter-job-stopped"
  resource_group_name = azurerm_resource_group.bizevents_rg.name
  scopes              = [azurerm_stream_analytics_job.biz_send_filter_stream[0].id]
  description         = "Stream Analytics job ${local.project}-evh-stream-send-filter-job has been stopped"

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.StreamAnalytics/streamingjobs/stop/action"
    status         = "Succeeded"
  }

  action {
    action_group_id = data.azurerm_monitor_action_group.email.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.slack.id
  }
  action {
    action_group_id = data.azurerm_monitor_action_group.opsgenie[0].id
  }

  tags     = merge(
    module.tag_config.tags,
    {
      workflow = "BIZ-EVENT-TO-SEND"
    }
  )
  location = var.location
}
