########################### KPI TPNP ###########################
resource "azurerm_data_factory_pipeline" "pipeline_KPI_TPNP" {

  name            = "SMO_KPI_TPNP_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  #   parameters = {
  #     daysToKeep = 90
  #   }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")

  variables = {
    run_id       = "",
    start_date   = "",
    count_record = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_TPNP.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "SMO_KPI_TPNP_DataSet"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_KPI_TPNP" {

  name            = "Trigger_KPI_TPNP"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 10
  frequency = "Minute"
  activated = true
  time_zone = "W. Europe Standard Time"

  description   = "Description of Trigger_KPI_TPNP"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_KPI_TPNP.name

}



########################### KPI TPNP RECUPERO ###########################


resource "azurerm_data_factory_pipeline" "pipeline_KPI_TPNP_Recupero" {

  name            = "SMO_KPI_TPNP_Recupero_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  parameters = {
    run_id     = "09753e8b-7920-453a-b54c-512ec3e39756"
    start_date = ""
  }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")

  activities_json = "[${templatefile("datafactory/pipelines/KPI_TPNP_Recupero.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "SMO_KPI_TPNP_DataSet"
  })}]"

}






########################### KPI TNSPO ###########################


resource "azurerm_data_factory_pipeline" "pipeline_KPI_TNSPO" {

  name            = "SMO_KPI_TNSPO_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  description     = "Last fix: 13/11/2024 14:25:00"

  #   parameters = {
  #     daysToKeep = 90
  #   }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")

  variables = {
    run_id       = "",
    start_date   = "",
    count_record = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_TNSPO.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "SMO_KPI_TNSPO_Dataset"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_KPI_TNSPO" {

  name            = "Trigger_KPI_TNSPO"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 10
  frequency = "Minute"
  activated = true
  time_zone = "W. Europe Standard Time"

  description   = "Description of Trigger_KPI_TNSPO"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_KPI_TNSPO.name

}


########################### KPI TNSPO_DASPO ###########################


resource "azurerm_data_factory_pipeline" "pipeline_KPI_TPSPO_DASPO" {

  name            = "SMO_KPI_KPI_TPSPO_DASPO_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  #   parameters = {
  #     daysToKeep = 90
  #   }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")

  variables = {
    run_id       = "",
    start_date   = "",
    count_record = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_TPSPO_DASPO.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "SMO_KPI_TPSPO_DASPO_Dataset"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_KPI_TPSPO_DASPO" {

  name            = "Trigger_KPI_TPSPO_DASPO"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 30
  frequency = "Minute"
  activated = true
  time_zone = "W. Europe Standard Time"

  description   = "Description of Trigger_KPI_TPSPO_DASPO"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_KPI_TPSPO_DASPO.name

}


########################### KPI FDR IMPORT ESITI ###########################


resource "azurerm_data_factory_pipeline" "pipeline_KPI_FDR_IMPORT_ESITI" {

  name            = "SMO_KPI_FDR_IMPORT_ESITI_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    date_trigger = "",
    date_start   = "",
    date_end     = "",
    date_only    = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_FDR_IMPORT_ESITI.json", {
    cosmos_dataset  = "SMO_COSMOS_BIZEVENTS_OK_DataSet"
    esiti_dataset   = "SMO_KPI_ESITI_DAILY_DataSet"
    details_dataset = "SMO_KPI_RENDICONTAZIONI_DETAILS_DataSet"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_KPI_FDR_IMPORT_ESITI" {

  name            = "Trigger_KPI_FDR_IMPORT_ESITI"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 1
  frequency  = "Hour"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2023-12-13T14:10:00Z"

  description   = "Description of Trigger_KPI_FDR_IMPORT_ESITI"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_KPI_FDR_IMPORT_ESITI.name

}

########################### KPI FDR IMPORT ESITI MANUALE ###########################

resource "azurerm_data_factory_pipeline" "pipeline_KPI_FDR_IMPORT_ESITI_Manuale" {

  name            = "SMO_KPI_FDR_IMPORT_ESITI_Manuale_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  #   parameters = {
  #     daysToKeep = 90
  #   }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")

  parameters = {
    date_trigger = ""
  }

  variables = {
    date_start = "",
    date_end   = "",
    date_only  = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_FDR_IMPORT_ESITI_Manuale.json", {
    cosmos_dataset  = "SMO_COSMOS_BIZEVENTS_OK_DataSet"
    esiti_dataset   = "SMO_KPI_ESITI_DAILY_DataSet"
    details_dataset = "SMO_KPI_RENDICONTAZIONI_DETAILS_DataSet"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}





########################### KPI FDR IMPORT ESITI MANUALE DAILY ###########################

resource "azurerm_data_factory_pipeline" "pipeline_KPI_FDR_IMPORT_ESITI_DAILY_Manuale" {

  name            = "SMO_KPI_FDR_IMPORT_ESITI_DAILY_Manuale_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  #   parameters = {
  #     daysToKeep = 90
  #   }

  # activities_json = file("datafactory/pipelines/KPI_TPNP.json")


  parameters = {
    date_trigger = "",
    nh           = 24
  }

  variables = {
    i          = "",
    _i         = "",
    date_start = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_FDR_IMPORT_ESITI_DAILY_Manuale.json", {
    reference_pipeline = "SMO_KPI_FDR_IMPORT_ESITI_Manuale_Pipeline"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}



########################### KPI FDR ELABORAZIONE ###########################


resource "azurerm_data_factory_pipeline" "pipeline_KPI_FDR_RENDICONTAZIONI" {

  name            = "SMO_KPI_FDR_RENDICONTAZIONI_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    date_trigger = "",
    date_start   = "",
    date_end     = "",
    date_only    = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/KPI_FDR_RENDICONTAZIONI.json", {
    inputdataset  = "SMO_KPI_RENDICONTAZIONI_DETAILS_DataSet"
    outputdataset = "SMO_KPI_RENDICONTAZIONI_DataSet"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}


resource "azurerm_data_factory_trigger_schedule" "Trigger_KPI_FDR_RENDICONTAZIONI" {

  name            = "Trigger_KPI_FDR_RENDICONTAZIONI"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Day"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    hours   = [3]
    minutes = [0]
  }

  description   = "Description of Trigger_KPI_FDR_IMPORT_ESITI"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_KPI_FDR_RENDICONTAZIONI.name

}

########################### KPI PDND TPNP ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_TPNP" {

  name            = "PDND_KPI_TPNP_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_TPNP.json", {
    inputdataset = "SMO_ReEvent_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_TPNP" {

  name            = "Trigger_PDND_KPI_TPNP"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_TPNP pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_TPNP.name
}

########################### KPI PDND DASPO ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_DASPO" {

  name            = "PDND_KPI_DASPO_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_DASPO.json", {
    inputdataset = "SMO_ReEvent_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_DASPO" {

  name            = "Trigger_PDND_KPI_DASPO"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_DASPO pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_DASPO.name
}

########################### KPI PDND LFDR ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_LFDR" {

  name            = "PDND_KPI_LFDR_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_LFDR.json", {
    inputdataset = "SMO_KPI_RENDICONTAZIONI_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_LFDR" {

  name            = "Trigger_PDND_KPI_LFDR"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_LFDR pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_LFDR.name
}

########################### KPI PDND LSPO ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_LSPO" {

  name            = "PDND_KPI_LSPO_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_LSPO.json", {
    inputdataset = "SMO_ReEvent_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_LSPO" {

  name            = "Trigger_PDND_KPI_LSPO"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_LSPO pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_LSPO.name
}

########################### KPI PDND NRFDR ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_NRFDR" {

  name            = "PDND_KPI_NRFDR_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_NRFDR.json", {
    inputdataset = "SMO_KPI_RENDICONTAZIONI_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_NRFDR" {

  name            = "Trigger_PDND_KPI_NRFDR"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_NRFDR pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_NRFDR.name
}

########################### KPI PDND TNSPO ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_TNSPO" {

  name            = "PDND_KPI_TNSPO_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_TNSPO.json", {
    inputdataset = "SMO_ReEvent_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_TNSPO" {

  name            = "Trigger_PDND_KPI_TNSPO"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_TNSPO pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_TNSPO.name
}

########################### KPI PDND WAFDR ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_WAFDR" {

  name            = "PDND_KPI_WAFDR_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_WAFDR.json", {
    inputdataset = "SMO_KPI_RENDICONTAZIONI_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_WAFDR" {

  name            = "Trigger_PDND_KPI_WAFDR"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_WAFDR pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_WAFDR.name
}

########################### KPI PDND WPNFDR ###########################
resource "azurerm_data_factory_pipeline" "pipeline_PDND_KPI_WPNFDR" {

  name            = "PDND_KPI_WPNFDR_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
  depends_on      = [azapi_resource.data_factory_global_parameters]

  variables = {
    startDate  = "",
    endDate    = "",
    item       = "",
    jsonChunk  = "",
    jsonResult = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/PDND_KPI_WPNFDR.json", {
    inputdataset = "SMO_KPI_RENDICONTAZIONI_DataSet"
  })}]"

  #  depends_on = [
  #    azurerm_data_factory_custom_dataset.qi_datasets
  #  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_PDND_KPI_WPNFDR" {

  name            = "Trigger_PDND_KPI_WPNFDR"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Month"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    days_of_month = [10]
    hours         = [6]
    minutes       = [0]
  }

  description   = "Trigger for PDND_KPI_WPNFDR pipeline"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_PDND_KPI_WPNFDR.name
}



########################### KPI QPT TIMEOUT ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_QPT_TIMEOUT" {

  name            = "SMO_QPT_TIMEOUT_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    run_id         = "",
    start_pipeline = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_QPT_TIMEOUT.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "CRUSC8_RECORDED_TIMEOUT"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_QPT_TIMEOUT" {

  name            = "Trigger_SMO_QPT_TIMEOUT"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 15
  frequency  = "Minute"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2025-09-30T00:00:00Z"

  description   = "Description of SMO_QPT_TIMEOUT"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_QPT_TIMEOUT.name

}


########################### KPI QPT TAXONOMY ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_QPT_TAXONOMY_AGGREGATE" {

  name            = "SMO_QPT_TAXONOMY_AGGREGATE_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    run_id         = "",
    start_pipeline = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_QPT_TAXONOMY_AGGREGATE.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "CRUSC8_TAXONOMY_AGGREGATE_POSITION"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_QPT_TAXONOMY_AGGREGATE" {

  name            = "Trigger_SMO_QPT_TAXONOMY_AGGREGATE"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 6
  frequency  = "Hour"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2025-09-30T00:00:00Z"

  description   = "Description of SMO_QPT_TAXONOMY_AGGREGATE"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_QPT_TAXONOMY_AGGREGATE.name

}


########################### KPI QPT RECEIPT ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_QPT_RECEIPT" {

  name            = "SMO_QPT_RECEIPT_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    run_id         = "",
    start_pipeline = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_QPT_RECEIPT.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "CRUSC8_PAYMENT_RECEIPT"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_QPT_RECEIPT" {

  name            = "Trigger_SMO_QPT_RECEIPT"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 6
  frequency  = "Hour"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2025-09-30T00:00:00Z"

  description   = "Description of SMO_QPT_RECEIPT"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_QPT_RECEIPT.name

}


########################### KPI QPT TRANSACTION ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_QPT_TRANSACTION" {

  name            = "SMO_QPT_TRANSACTION_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    run_id         = "",
    start_pipeline = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_QPT_TRANSACTION.json", {
    inputdataset  = "SMO_ReEvent_DataSet"
    outputdataset = "CRUSC8_TRANSACTION"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_QPT_TRANSACTION" {

  name            = "Trigger_SMO_QPT_TRANSACTION"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 1
  frequency  = "Day"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2026-01-01T05:00:00Z"

  description   = "Description of SMO_QPT_TRANSACTION"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_QPT_TRANSACTION.name

}


########################### IMPORT ANAGRAFICA ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_IMPORT_ANAGRAFICA" {

  name            = "SMO_IMPORT_ANAGRAFICA_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  variables = {
    run_id     = "",
    start_date = ""
  }


  activities_json = "[${templatefile("datafactory/pipelines/IMPORT_ANAGRAFICA.json", {
    inputdataset_PT_PA                  = "CFG_INTERMEDIARI_PA"
    outputdataset_PT_PA                 = "SMO_INTERMEDIARI_PA_DataSet"
    inputdataset_PT_PSP                 = "CFG_INTERMEDIARI_PSP"
    outputdataset_PT_PSP                = "SMO_INTERMEDIARI_PSP_DataSet"
    inputdataset_PA                     = "CFG_PA"
    outputdataset_PA                    = "SMO_PA_DataSet"
    inputdataset_PSP                    = "CFG_PSP"
    outputdataset_PSP                   = "SMO_PSP_DataSet"
    output_PA_HISTORY                   = "SMO_PA_HISTORY_DataSet"
    output_PSP_HISTORY                  = "SMO_PSP_HISTORY_DataSet"
    output_INTERMEDIARI_PSP_HISTORY     = "SMO_INTERMEDIARI_PSP_HISTORY_DataSet"
    output_INTERMEDIARI_PA_HISTORY      = "SMO_INTERMEDIARI_PA_HISTORY_DataSet"
    output_INTERMEDIARI_REL_PA          = "SMO_INTERMEDIARI_REL_PA_DataSet"
    output_INTERMEDIARI_REL_PSP         = "SMO_INTERMEDIARI_REL_PSP_DataSet"
    output_INTERMEDIARI_REL_PA_HISTORY  = "SMO_INTERMEDIARI_REL_PA_HISTORY_DataSet"
    output_INTERMEDIARI_REL_PSP_HISTORY = "SMO_INTERMEDIARI_REL_PSP_HISTORY_DataSet"
    dataexplorerset                     = "AzureDataExplorer${var.env_short}LinkService"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}


resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_IMPORT_ANAGRAFICA" {

  name            = "Trigger_SMO_IMPORT_ANAGRAFICA"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval   = 1
  frequency  = "Day"
  activated  = true
  time_zone  = "W. Europe Standard Time"
  start_time = "2026-01-01T03:00:00Z"

  description   = "Description of SMO_IMPORT_ANAGRAFICA"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_IMPORT_ANAGRAFICA.name

}


######## Manual import Esiti

#resource "azurerm_data_factory_pipeline" "pipeline_SMO_MANUAL_IMPORT_KPI_ESITI_DAILY" {
#
#  name            = "SMO_MANUAL_IMPORT_KPI_ESITI_DAILY"
#  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id
#
#  variables = {
#    date_start = "",
#    date_end   = ""
#  }
#
#  parameters = {
#    all_dates = {
#      type    = "array"
#      default = []
#    }
#  }
#
#
#  activities_json = "[${templatefile("datafactory/pipelines/SMO_MANUAL_IMPORT_KPI_ESITI_DAILY.json", {
#    input_cosmos   = "SMO_COSMOS_BIZEVENTS_OK_DataSet"
#    output_dataset = "SMO_KPI_ESITI_DAILY_DataSet"
#  })}]"
#
#
#
#
#  depends_on = [
#    azurerm_data_factory_custom_dataset.qi_datasets
#  ]
#}


resource "azapi_resource" "pipeline_SMO_MANUAL_IMPORT_KPI_ESITI_DAILY" {
  type      = "Microsoft.DataFactory/factories/pipelines@2018-06-01"
  name      = "SMO_MANUAL_IMPORT_KPI_ESITI_DAILY"
  parent_id = data.azurerm_data_factory.obeserv_data_factory.id

  body = {
    properties = {
      parameters = {
        all_dates = {
          type = "Array"
        }
      },

      activities = ["${jsondecode(templatefile("datafactory/pipelines/SMO_MANUAL_IMPORT_KPI_ESITI_DAILY.json", {
        input_cosmos   = "SMO_COSMOS_BIZEVENTS_OK_DataSet"
        output_dataset = "SMO_KPI_ESITI_DAILY_DataSet"
      }))}"]
      variables = {
        date_start = {
          type = "String"
        },
        date_end = {
          type = "String"
        },
      },
    }
  }
}



resource "azapi_resource" "pipeline_SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_HOURLY" {
  type      = "Microsoft.DataFactory/factories/pipelines@2018-06-01"
  name      = "SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_HOURLY"
  parent_id = data.azurerm_data_factory.obeserv_data_factory.id

  body = {
    properties = {
      parameters = {
        date_start = {
          type = "String"
        },
        iteration = {
          type         = "int",
          defaultValue = 1
        }
      },

      activities = ["${jsondecode(templatefile("datafactory/pipelines/SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_HOURLY.json", {
        input_cosmos   = "SMO_KPI_ESITI_DAILY_DataSet"
        output_dataset = "SMO_KPI_RENDICONTAZIONI_DETAILS_DataSet"
      }))}"]
      variables = {
        counter = {
          type         = "Integer"
          defaultValue = 0
        },
        appoggio = {
          type         = "Integer"
          defaultValue = 0
        },
      },
    }
  }
}



resource "azapi_resource" "pipeline_SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_30_MINS" {
  type      = "Microsoft.DataFactory/factories/pipelines@2018-06-01"
  name      = "SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_30_MINS"
  parent_id = data.azurerm_data_factory.obeserv_data_factory.id

  body = {
    properties = {
      parameters = {
        date_start = {
          type = "String"
        },
        iteration = {
          type         = "int",
          defaultValue = 1
        }
      },

      activities = ["${jsondecode(templatefile("datafactory/pipelines/SMO_MANUAL_KPI_RENDICONTAZIONI_DETAILS_30_MINS.json", {
        input_cosmos   = "SMO_KPI_ESITI_DAILY_DataSet"
        output_dataset = "SMO_KPI_RENDICONTAZIONI_DETAILS_DataSet"
      }))}"]
      variables = {
        counter = {
          type         = "Integer"
          defaultValue = 0
        },
        appoggio = {
          type         = "Integer"
          defaultValue = 0
        },
      },
    }
  }
}

data "azurerm_storage_account" "crusc8_storage_account" {
  name                = "pagopa${var.env_short}itncrusc8besa"
  resource_group_name = "pagopa-${var.env_short}-itn-crusc8-sa-rg"
}

# grant di contributor ad adx
resource "azurerm_role_assignment" "adx_role_on_storage_account_crusc8" {
  scope                = data.azurerm_storage_account.crusc8_storage_account.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_kusto_cluster.data_explorer_cluster[0].identity[0].principal_id
}

# grant di contributor ad adf
resource "azurerm_role_assignment" "adf_role_on_storage_account_crusc8" {
  scope                = data.azurerm_storage_account.crusc8_storage_account.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_data_factory.obeserv_data_factory.identity[0].principal_id
}

# creo il path a fdr export
resource "azurerm_storage_container" "fdr_export_path" {
  name               = "fdr-export"
  storage_account_id = data.azurerm_storage_account.crusc8_storage_account.id
}






########################### EXPORT CRUSC8 ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_EXPORT_FLUX_CRUSC8" {

  name            = "SMO_EXPORT_FLUX_CRUSC8_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id


  parameters = {
    date_trigger = ""
  }
  variables = {
    date_start   = "",
    date_end     = "",
    path_storage = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_EXPORT_FLUX_CRUSC8.json", {
    linked_service_adx = "AzureDataExplorer${var.env_short}LinkService"
    storage_name       = data.azurerm_storage_account.crusc8_storage_account.name
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_EXPORT_FLUX_CRUSC8" {

  name            = "Trigger_SMO_EXPORT_FLUX_CRUSC8"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 1
  frequency = "Day"
  activated = true
  time_zone = "W. Europe Standard Time"
  schedule {
    hours   = [3]
    minutes = [0]
  }

  description   = "Description of Trigger_SMO_EXPORT_FLUX_CRUSC8"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_EXPORT_FLUX_CRUSC8.name

  pipeline_parameters = {
    date_trigger = "@trigger().scheduledTime"
  }
}


########################### END EXPORT CRUSC8 ###########################





########################### AGGREGATION TIME ###########################

resource "azurerm_data_factory_pipeline" "pipeline_SMO_AGGREGATION_METHOD" {

  name            = "SMO_AGGREGATION_METHOD_Pipeline"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id


  parameters = {
    date_trigger = ""
  }
  variables = {
    date_start = "",
    date_end   = ""
  }

  activities_json = "[${templatefile("datafactory/pipelines/SMO_AGGREGATION_METHOD.json", {
    linked_service_adx = "AzureDataExplorer${var.env_short}LinkService"
  })}]"

  depends_on = [
    azurerm_data_factory_custom_dataset.qi_datasets
  ]
}

resource "azurerm_data_factory_trigger_schedule" "Trigger_SMO_AGGREGATION_METHOD" {

  name            = "Trigger_SMO_AGGREGATION_METHOD"
  data_factory_id = data.azurerm_data_factory.obeserv_data_factory.id

  interval  = 10
  frequency = "Minute"
  activated = true
  time_zone = "W. Europe Standard Time"


  description   = "Description of Trigger_SMO_AGGREGATION_METHOD"
  pipeline_name = azurerm_data_factory_pipeline.pipeline_SMO_AGGREGATION_METHOD.name

  pipeline_parameters = {
    date_trigger = "@trigger().scheduledTime"
  }
}


########################### END AGGREGATION TIME ###########################