{
  "openapi": "3.0.3",
  "info": {
    "title": "QA Hub API",
    "version": "0.1.0"
  },
  "servers": [
    {
      "url": "https://${hostname}"
    }
  ],
  "paths": {
    "/api/v1/health": {
      "get": {
        "tags": [
          "health"
        ],
        "summary": "Health",
        "operationId": "health_api_v1_health_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "additionalProperties": true,
                  "type": "object",
                  "title": "Response Health Api V1 Health Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/settings": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "Get Settings",
        "operationId": "get_settings_api_v1_bdd_settings_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SettingsOut"
                }
              }
            }
          }
        }
      },
      "put": {
        "tags": [
          "bdd"
        ],
        "summary": "Update Settings",
        "operationId": "update_settings_api_v1_bdd_settings_put",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/SettingsUpdate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SettingsOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/settings/test": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Test Connection",
        "operationId": "test_connection_api_v1_bdd_settings_test_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "additionalProperties": true,
                  "type": "object",
                  "title": "Response Test Connection Api V1 Bdd Settings Test Post"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/projects": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "List Projects",
        "operationId": "list_projects_api_v1_bdd_projects_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/ProjectOut"
                  },
                  "type": "array",
                  "title": "Response List Projects Api V1 Bdd Projects Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Create Project",
        "operationId": "create_project_api_v1_bdd_projects_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ProjectCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProjectOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/projects/{project_id}": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "Get Project",
        "operationId": "get_project_api_v1_bdd_projects__project_id__get",
        "parameters": [
          {
            "name": "project_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Project Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProjectOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "put": {
        "tags": [
          "bdd"
        ],
        "summary": "Update Project",
        "operationId": "update_project_api_v1_bdd_projects__project_id__put",
        "parameters": [
          {
            "name": "project_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Project Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ProjectUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProjectOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "bdd"
        ],
        "summary": "Delete Project",
        "operationId": "delete_project_api_v1_bdd_projects__project_id__delete",
        "parameters": [
          {
            "name": "project_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Project Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/projects/{project_id}/scenarios": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "List Project Scenarios",
        "operationId": "list_project_scenarios_api_v1_bdd_projects__project_id__scenarios_get",
        "parameters": [
          {
            "name": "project_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Project Id"
            }
          },
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Status",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ScenarioOut"
                  },
                  "title": "Response List Project Scenarios Api V1 Bdd Projects  Project Id  Scenarios Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/scenarios": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "List All Scenarios",
        "operationId": "list_all_scenarios_api_v1_bdd_scenarios_get",
        "parameters": [
          {
            "name": "project_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Project Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Status",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "page",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "minimum": 1,
              "default": 1,
              "title": "Page"
            }
          },
          {
            "name": "page_size",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 100,
              "minimum": 1,
              "default": 20,
              "title": "Page Size"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PaginatedResponse_ScenarioOut_"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Create Scenario",
        "operationId": "create_scenario_api_v1_bdd_scenarios_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ScenarioCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ScenarioOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/scenarios/{scenario_id}": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "Get Scenario",
        "operationId": "get_scenario_api_v1_bdd_scenarios__scenario_id__get",
        "parameters": [
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ScenarioOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "put": {
        "tags": [
          "bdd"
        ],
        "summary": "Update Scenario",
        "operationId": "update_scenario_api_v1_bdd_scenarios__scenario_id__put",
        "parameters": [
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ScenarioUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ScenarioOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "bdd"
        ],
        "summary": "Delete Scenario",
        "operationId": "delete_scenario_api_v1_bdd_scenarios__scenario_id__delete",
        "parameters": [
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/scenarios/{scenario_id}/export": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "Export Scenario",
        "operationId": "export_scenario_api_v1_bdd_scenarios__scenario_id__export_get",
        "parameters": [
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {}
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/parse": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Parse Requirement",
        "operationId": "parse_requirement_api_v1_bdd_parse_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ParseRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ParseResponse"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/parse/file": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Parse File",
        "operationId": "parse_file_api_v1_bdd_parse_file_post",
        "requestBody": {
          "content": {
            "multipart/form-data": {
              "schema": {
                "$ref": "#/components/schemas/Body_parse_file_api_v1_bdd_parse_file_post"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ParseResponse"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/generate": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Generate Scenarios",
        "operationId": "generate_scenarios_api_v1_bdd_generate_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/GenerateRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {}
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/ollama/status": {
      "get": {
        "tags": [
          "bdd"
        ],
        "summary": "Ollama Status",
        "operationId": "ollama_status_api_v1_bdd_ollama_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/OllamaStatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/ollama/start": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Ollama Start",
        "operationId": "ollama_start_api_v1_bdd_ollama_start_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/OllamaStatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/bdd/ollama/stop": {
      "post": {
        "tags": [
          "bdd"
        ],
        "summary": "Ollama Stop",
        "operationId": "ollama_stop_api_v1_bdd_ollama_stop_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/OllamaStatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/features": {
      "get": {
        "tags": [
          "features"
        ],
        "summary": "List Feature Visibility",
        "operationId": "list_feature_visibility_api_v1_features_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/FeatureVisibilityResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/features/{feature_key}": {
      "patch": {
        "tags": [
          "features"
        ],
        "summary": "Update Feature Visibility",
        "operationId": "update_feature_visibility_api_v1_features__feature_key__patch",
        "parameters": [
          {
            "name": "feature_key",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Feature Key"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/FeatureVisibilityUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/FeatureVisibilityUpdateResponse"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/psp-fees": {
      "get": {
        "tags": [
          "psp-fees"
        ],
        "summary": "List Psp Fees",
        "operationId": "list_psp_fees_api_v1_psp_fees_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PspFeeListResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/psp-fees/sync": {
      "post": {
        "tags": [
          "psp-fees"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_psp_fees_sync_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PspFeeSyncResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/gpd-position/snapshots": {
      "get": {
        "tags": [
          "gpd-position"
        ],
        "summary": "List Snapshots",
        "operationId": "list_snapshots_api_v1_gpd_position_snapshots_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/GpdPositionsResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/gpd-position/sync": {
      "post": {
        "tags": [
          "gpd-position"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_gpd_position_sync_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/GpdPositionSyncResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/pagopa-in-numeri": {
      "get": {
        "tags": [
          "pagopa-in-numeri"
        ],
        "summary": "Get Pagopa Numbers",
        "description": "All datasets, keyed by query-data-id, with the freshness of each domain.",
        "operationId": "get_pagopa_numbers_api_v1_pagopa_in_numeri_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PbtnSnapshotOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/pagopa-in-numeri/domains/{domain}": {
      "get": {
        "tags": [
          "pagopa-in-numeri"
        ],
        "summary": "Get Pagopa Numbers Domain Year",
        "description": "One year of a domain written once per year (e.g. fatturazione), shaped like the snapshot.",
        "operationId": "get_pagopa_numbers_domain_year_api_v1_pagopa_in_numeri_domains__domain__get",
        "parameters": [
          {
            "name": "domain",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "pattern": "^[a-z0-9_-]{1,64}$",
              "title": "Domain"
            }
          },
          {
            "name": "year",
            "in": "query",
            "required": true,
            "schema": {
              "type": "integer",
              "maximum": 2100,
              "minimum": 2000,
              "title": "Year"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PbtnSnapshotOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/pagopa-in-numeri/datasets/{query_data_id}": {
      "get": {
        "tags": [
          "pagopa-in-numeri"
        ],
        "summary": "Get Pagopa Numbers Dataset",
        "operationId": "get_pagopa_numbers_dataset_api_v1_pagopa_in_numeri_datasets__query_data_id__get",
        "parameters": [
          {
            "name": "query_data_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "pattern": "^[a-z0-9_]{1,128}$",
              "title": "Query Data Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PbtnDatasetOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/pagopa-in-numeri/refresh": {
      "post": {
        "tags": [
          "pagopa-in-numeri"
        ],
        "summary": "Refresh Pagopa Numbers",
        "description": "Reloads the files now, without waiting for the cache to expire.",
        "operationId": "refresh_pagopa_numbers_api_v1_pagopa_in_numeri_refresh_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PbtnSnapshotOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/sanp-health/reports": {
      "get": {
        "tags": [
          "sanp-health"
        ],
        "summary": "List Reports",
        "operationId": "list_reports_api_v1_sanp_health_reports_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SanpHealthReportsResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/sanp-health/reports/latest": {
      "get": {
        "tags": [
          "sanp-health"
        ],
        "summary": "Get Latest Report",
        "operationId": "get_latest_report_api_v1_sanp_health_reports_latest_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SanpHealthLatestResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/sanp-health/reports/{run_id}": {
      "get": {
        "tags": [
          "sanp-health"
        ],
        "summary": "Get Report",
        "operationId": "get_report_api_v1_sanp_health_reports__run_id__get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SanpHealthReportDetailOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/sanp-health/sync": {
      "post": {
        "tags": [
          "sanp-health"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_sanp_health_sync_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SanpHealthSyncResult"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/sanp-health/sync-status": {
      "get": {
        "tags": [
          "sanp-health"
        ],
        "summary": "Get Sync Status",
        "operationId": "get_sync_status_api_v1_sanp_health_sync_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "title": "Response Get Sync Status Api V1 Sanp Health Sync Status Get",
                  "$ref": "#/components/schemas/SanpHealthSyncStatusOut",
                  "nullable": true
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/apim": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Apim",
        "operationId": "get_apim_api_v1_ea_apim_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "pattern": "^(dev|uat|prod)$",
              "default": "prod",
              "title": "Env"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApimViewOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/apim/components/{node_id}": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Component Apis",
        "operationId": "get_component_apis_api_v1_ea_apim_components__node_id__get",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ApimComponentApi"
                  },
                  "title": "Response Get Component Apis Api V1 Ea Apim Components  Node Id  Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/apim/runs": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Runs",
        "operationId": "get_runs_api_v1_ea_apim_runs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApimRunsOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/apim/sync": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_ea_apim_sync_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ApimSyncRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApimRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/kb": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Kb",
        "operationId": "get_kb_api_v1_ea_kb_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaKbResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/nodes/{node_id}": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Node",
        "operationId": "get_node_api_v1_ea_nodes__node_id__get",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaNodeDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "patch": {
        "tags": [
          "ea-map"
        ],
        "summary": "Update Node",
        "operationId": "update_node_api_v1_ea_nodes__node_id__patch",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaNodeUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaNodeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/infra": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Infra",
        "description": "Infrastructure of one environment, from the Terraform of the platform.",
        "operationId": "get_infra_api_v1_ea_infra_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "pattern": "^(prod|uat|dev)$",
              "default": "prod",
              "title": "Env"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaInfraViewOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/infra/resources/{resource_id}": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Infra Resource",
        "operationId": "get_infra_resource_api_v1_ea_infra_resources__resource_id__get",
        "parameters": [
          {
            "name": "resource_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Resource Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaInfraResourceDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/nodes/{node_id}/impact": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Impact",
        "operationId": "get_impact_api_v1_ea_nodes__node_id__impact_get",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          },
          {
            "name": "depth",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 6,
              "minimum": 1,
              "default": 3,
              "title": "Depth"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaImpactResponse"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/live": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Live",
        "description": "Outcomes of the test runs of the last ``days`` in ``env``, on the map nodes.",
        "operationId": "get_live_api_v1_ea_live_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "pattern": "^(DEV|UAT|PROD)$",
              "default": "DEV",
              "title": "Env"
            }
          },
          {
            "name": "days",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 30,
              "minimum": 1,
              "default": 7,
              "title": "Days"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaLiveOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/flows": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "List Flows",
        "description": "Curated payment flows (SANP), step by step, on the nodes of the map.",
        "operationId": "list_flows_api_v1_ea_flows_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/EaFlowOut"
                  },
                  "type": "array",
                  "title": "Response List Flows Api V1 Ea Flows Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/assistant/settings": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Assistant Settings",
        "operationId": "get_assistant_settings_api_v1_ea_assistant_settings_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/AssistantSettingsOut"
                }
              }
            }
          }
        }
      },
      "put": {
        "tags": [
          "ea-map"
        ],
        "summary": "Update Assistant Settings",
        "operationId": "update_assistant_settings_api_v1_ea_assistant_settings_put",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/AssistantConfig"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/AssistantSettingsOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/impact/rules": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Release Impact Rules",
        "operationId": "release_impact_rules_api_v1_ea_impact_rules_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaImpactRulesOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/impact/release": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Release Impact",
        "operationId": "release_impact_api_v1_ea_impact_release_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaReleaseImpactRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaReleaseImpactOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/assistant/chat": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Assistant Chat",
        "operationId": "assistant_chat_api_v1_ea_assistant_chat_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaAssistantRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaAssistantOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/edges": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Create Edge",
        "operationId": "create_edge_api_v1_ea_edges_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaEdgeCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaEdgeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/edges/{edge_id}": {
      "patch": {
        "tags": [
          "ea-map"
        ],
        "summary": "Update Edge",
        "operationId": "update_edge_api_v1_ea_edges__edge_id__patch",
        "parameters": [
          {
            "name": "edge_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Edge Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaEdgeUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaEdgeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/edges/{edge_id}/verify": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Verify Edge",
        "operationId": "verify_edge_api_v1_ea_edges__edge_id__verify_post",
        "parameters": [
          {
            "name": "edge_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Edge Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaEdgeNote"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaEdgeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/edges/{edge_id}/remove": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Remove Edge",
        "operationId": "remove_edge_api_v1_ea_edges__edge_id__remove_post",
        "parameters": [
          {
            "name": "edge_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Edge Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaEdgeNote"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaEdgeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/nodes": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Create Node",
        "operationId": "create_node_api_v1_ea_nodes_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaNodeCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaNodeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/nodes/{node_id}/qa": {
      "patch": {
        "tags": [
          "ea-map"
        ],
        "summary": "Update Qa",
        "operationId": "update_qa_api_v1_ea_nodes__node_id__qa_patch",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaQaUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaQaOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/nodes/{node_id}/history": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Node History",
        "operationId": "node_history_api_v1_ea_nodes__node_id__history_get",
        "parameters": [
          {
            "name": "node_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Node Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/EaHistoryItem"
                  },
                  "title": "Response Node History Api V1 Ea Nodes  Node Id  History Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/sync": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_ea_sync_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaSyncRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaSyncRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/sync-status": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "Get Sync Status",
        "operationId": "get_sync_status_api_v1_ea_sync_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaSyncStatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/sync-runs": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "List Sync Runs",
        "operationId": "list_sync_runs_api_v1_ea_sync_runs_get",
        "parameters": [
          {
            "name": "limit",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 100,
              "minimum": 1,
              "default": 10,
              "title": "Limit"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/EaSyncRunOut"
                  },
                  "title": "Response List Sync Runs Api V1 Ea Sync Runs Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/changes": {
      "get": {
        "tags": [
          "ea-map"
        ],
        "summary": "List Changes",
        "operationId": "list_changes_api_v1_ea_changes_get",
        "parameters": [
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "default": "pending,conflict",
              "title": "Status"
            }
          },
          {
            "name": "run_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Run Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "limit",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 2000,
              "minimum": 1,
              "default": 500,
              "title": "Limit"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/EaChangeOut"
                  },
                  "title": "Response List Changes Api V1 Ea Changes Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/changes/{change_id}/approve": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Approve Change",
        "operationId": "approve_change_api_v1_ea_changes__change_id__approve_post",
        "parameters": [
          {
            "name": "change_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Change Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaChangeDecision"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaChangeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/changes/{change_id}/reject": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Reject Change",
        "operationId": "reject_change_api_v1_ea_changes__change_id__reject_post",
        "parameters": [
          {
            "name": "change_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Change Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaChangeDecision"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EaChangeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/ea/changes/bulk": {
      "post": {
        "tags": [
          "ea-map"
        ],
        "summary": "Bulk Decide",
        "operationId": "bulk_decide_api_v1_ea_changes_bulk_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/EaChangeBulk"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "additionalProperties": {
                    "type": "string"
                  },
                  "type": "object",
                  "title": "Response Bulk Decide Api V1 Ea Changes Bulk Post"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/overview": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Overview",
        "operationId": "get_overview_api_v1_jira_overview_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraOverview"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/trend": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Trend",
        "operationId": "get_trend_api_v1_jira_trend_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraTrend"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/estimate-drift": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Estimate Drift",
        "operationId": "get_estimate_drift_api_v1_jira_estimate_drift_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraEstimateDrift"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/sanp/overview": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Sanp Overview",
        "operationId": "get_sanp_overview_api_v1_jira_sanp_overview_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraOverview"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/sanp/trend": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Sanp Trend",
        "operationId": "get_sanp_trend_api_v1_jira_sanp_trend_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraTrend"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/sanp/estimate-drift": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Sanp Estimate Drift",
        "operationId": "get_sanp_estimate_drift_api_v1_jira_sanp_estimate_drift_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraEstimateDrift"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/data/overview": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Data Overview",
        "operationId": "get_data_overview_api_v1_jira_data_overview_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraOverview"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/data/trend": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Data Trend",
        "operationId": "get_data_trend_api_v1_jira_data_trend_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraTrend"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/data/estimate-drift": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Data Estimate Drift",
        "operationId": "get_data_estimate_drift_api_v1_jira_data_estimate_drift_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/JiraEstimateDrift"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/jira/issue/{issue_key}": {
      "get": {
        "tags": [
          "jira"
        ],
        "summary": "Get Issue",
        "operationId": "get_issue_api_v1_jira_issue__issue_key__get",
        "parameters": [
          {
            "name": "issue_key",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Issue Key"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "object",
                  "additionalProperties": true,
                  "title": "Response Get Issue Api V1 Jira Issue  Issue Key  Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/status": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "Get Status",
        "operationId": "get_status_api_v1_releases_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/StatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/summary": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "Get Summary",
        "operationId": "get_summary_api_v1_releases_summary_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SummaryOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/applications/{application_id}": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "Get Application",
        "operationId": "get_application_api_v1_releases_applications__application_id__get",
        "parameters": [
          {
            "name": "application_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Application Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApplicationDetailOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/versions": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "Get Version",
        "description": "Last known version of an application (by ``product_key``) in an environment.",
        "operationId": "get_version_api_v1_releases_versions_get",
        "parameters": [
          {
            "name": "product_key",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "minLength": 1,
              "title": "Product Key"
            }
          },
          {
            "name": "env",
            "in": "query",
            "required": true,
            "schema": {
              "enum": [
                "DEV",
                "UAT",
                "PROD"
              ],
              "type": "string",
              "title": "Env"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/VersionOut"
                }
              }
            }
          },
          "404": {
            "description": "Application or version not found"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/sync-status": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "Get Sync Status",
        "operationId": "get_sync_status_api_v1_releases_sync_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "title": "Response Get Sync Status Api V1 Releases Sync Status Get",
                  "$ref": "#/components/schemas/SyncStatusOut",
                  "nullable": true
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/sync": {
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Trigger Sync",
        "operationId": "trigger_sync_api_v1_releases_sync_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ManualSyncIn"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SyncStatusOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/applications/{application_id}/refresh": {
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Refresh Application",
        "operationId": "refresh_application_api_v1_releases_applications__application_id__refresh_post",
        "parameters": [
          {
            "name": "application_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Application Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ManualSyncIn"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ApplicationRowOut"
                  },
                  "title": "Response Refresh Application Api V1 Releases Applications  Application Id  Refresh Post"
                }
              }
            }
          },
          "404": {
            "description": "Unknown or hidden application or product"
          },
          "409": {
            "description": "A full synchronization is in progress"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/products/{product_id}/refresh": {
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Refresh Product",
        "operationId": "refresh_product_api_v1_releases_products__product_id__refresh_post",
        "parameters": [
          {
            "name": "product_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Product Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ManualSyncIn"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ApplicationRowOut"
                  },
                  "title": "Response Refresh Product Api V1 Releases Products  Product Id  Refresh Post"
                }
              }
            }
          },
          "404": {
            "description": "Unknown or hidden application or product"
          },
          "409": {
            "description": "A full synchronization is in progress"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/products": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "List Products",
        "operationId": "list_products_api_v1_releases_catalog_products_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/ProductOut"
                  },
                  "type": "array",
                  "title": "Response List Products Api V1 Releases Catalog Products Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Create Product",
        "operationId": "create_product_api_v1_releases_catalog_products_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ProductIn"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProductOut"
                }
              }
            }
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/products/{product_id}": {
      "patch": {
        "tags": [
          "releases"
        ],
        "summary": "Update Product",
        "operationId": "update_product_api_v1_releases_catalog_products__product_id__patch",
        "parameters": [
          {
            "name": "product_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Product Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ProductPatch"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProductOut"
                }
              }
            }
          },
          "404": {
            "description": "Not found"
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "releases"
        ],
        "summary": "Delete Product",
        "operationId": "delete_product_api_v1_releases_catalog_products__product_id__delete",
        "parameters": [
          {
            "name": "product_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Product Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DeleteIn"
              }
            }
          }
        },
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "404": {
            "description": "Not found"
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/applications": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "List Applications",
        "operationId": "list_applications_api_v1_releases_catalog_applications_get",
        "parameters": [
          {
            "name": "product_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Product Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ApplicationOut"
                  },
                  "title": "Response List Applications Api V1 Releases Catalog Applications Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Create Application",
        "operationId": "create_application_api_v1_releases_catalog_applications_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ApplicationIn"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApplicationOut"
                }
              }
            }
          },
          "404": {
            "description": "Not found"
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/applications/check": {
      "post": {
        "tags": [
          "releases"
        ],
        "summary": "Check Application",
        "operationId": "check_application_api_v1_releases_catalog_applications_check_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/CheckIn"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/CheckOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/applications/{application_id}": {
      "patch": {
        "tags": [
          "releases"
        ],
        "summary": "Update Application",
        "operationId": "update_application_api_v1_releases_catalog_applications__application_id__patch",
        "parameters": [
          {
            "name": "application_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Application Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ApplicationPatch"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ApplicationOut"
                }
              }
            }
          },
          "404": {
            "description": "Not found"
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "releases"
        ],
        "summary": "Delete Application",
        "operationId": "delete_application_api_v1_releases_catalog_applications__application_id__delete",
        "parameters": [
          {
            "name": "application_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Application Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DeleteIn"
              }
            }
          }
        },
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "404": {
            "description": "Not found"
          },
          "409": {
            "description": "Conflict"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/test-objects": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "List Test Objects",
        "operationId": "list_test_objects_api_v1_releases_catalog_test_objects_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "type": "string"
                  },
                  "type": "array",
                  "title": "Response List Test Objects Api V1 Releases Catalog Test Objects Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/releases/catalog/ea-components": {
      "get": {
        "tags": [
          "releases"
        ],
        "summary": "List Ea Components",
        "operationId": "list_ea_components_api_v1_releases_catalog_ea_components_get",
        "parameters": [
          {
            "name": "q",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Q",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/EaComponentOut"
                  },
                  "title": "Response List Ea Components Api V1 Releases Catalog Ea Components Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/docs": {
      "get": {
        "tags": [
          "docs"
        ],
        "summary": "List Items",
        "operationId": "list_items_api_v1_docs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/DocItemOut"
                  },
                  "type": "array",
                  "title": "Response List Items Api V1 Docs Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "docs"
        ],
        "summary": "Create Item",
        "operationId": "create_item_api_v1_docs_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DocItemCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DocItemOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/docs/{item_id}": {
      "put": {
        "tags": [
          "docs"
        ],
        "summary": "Update Item",
        "operationId": "update_item_api_v1_docs__item_id__put",
        "parameters": [
          {
            "name": "item_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Item Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DocItemUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DocItemOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "docs"
        ],
        "summary": "Delete Item",
        "operationId": "delete_item_api_v1_docs__item_id__delete",
        "parameters": [
          {
            "name": "item_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Item Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/docs/proxy": {
      "get": {
        "tags": [
          "docs"
        ],
        "summary": "Proxy Html",
        "operationId": "proxy_html_api_v1_docs_proxy_get",
        "parameters": [
          {
            "name": "url",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Url"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "text/html": {
                "schema": {
                  "type": "string"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/dimensions": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "List Dimensions",
        "operationId": "list_dimensions_api_v1_dq_dimensions_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/DqDimensionOut"
                  },
                  "type": "array",
                  "title": "Response List Dimensions Api V1 Dq Dimensions Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "dq"
        ],
        "summary": "Create Dimension",
        "operationId": "create_dimension_api_v1_dq_dimensions_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqDimensionCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqDimensionOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/dimensions/{dimension_id}": {
      "patch": {
        "tags": [
          "dq"
        ],
        "summary": "Update Dimension",
        "operationId": "update_dimension_api_v1_dq_dimensions__dimension_id__patch",
        "parameters": [
          {
            "name": "dimension_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Dimension Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqDimensionUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqDimensionOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "dq"
        ],
        "summary": "Delete Dimension",
        "operationId": "delete_dimension_api_v1_dq_dimensions__dimension_id__delete",
        "parameters": [
          {
            "name": "dimension_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Dimension Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/domains": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "List Domains",
        "operationId": "list_domains_api_v1_dq_domains_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/DqDomainOut"
                  },
                  "type": "array",
                  "title": "Response List Domains Api V1 Dq Domains Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "dq"
        ],
        "summary": "Create Domain",
        "operationId": "create_domain_api_v1_dq_domains_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqDomainCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqDomainOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/domains/{domain_id}": {
      "patch": {
        "tags": [
          "dq"
        ],
        "summary": "Update Domain",
        "operationId": "update_domain_api_v1_dq_domains__domain_id__patch",
        "parameters": [
          {
            "name": "domain_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Domain Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqDomainUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqDomainOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "dq"
        ],
        "summary": "Delete Domain",
        "operationId": "delete_domain_api_v1_dq_domains__domain_id__delete",
        "parameters": [
          {
            "name": "domain_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Domain Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/catalog": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "List Catalog Controls",
        "operationId": "list_catalog_controls_api_v1_dq_catalog_get",
        "parameters": [
          {
            "name": "category",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Category",
              "$ref": "#/components/schemas/DqCategory",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/DqCatalogControlOut"
                  },
                  "title": "Response List Catalog Controls Api V1 Dq Catalog Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "dq"
        ],
        "summary": "Create Catalog Control",
        "operationId": "create_catalog_control_api_v1_dq_catalog_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqCatalogControlCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqCatalogControlOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/catalog/{control_id}": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "Get Catalog Control",
        "operationId": "get_catalog_control_api_v1_dq_catalog__control_id__get",
        "parameters": [
          {
            "name": "control_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Control Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqCatalogControlOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "patch": {
        "tags": [
          "dq"
        ],
        "summary": "Update Catalog Control",
        "operationId": "update_catalog_control_api_v1_dq_catalog__control_id__patch",
        "parameters": [
          {
            "name": "control_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Control Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqCatalogControlUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqCatalogControlOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "dq"
        ],
        "summary": "Delete Catalog Control",
        "operationId": "delete_catalog_control_api_v1_dq_catalog__control_id__delete",
        "parameters": [
          {
            "name": "control_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Control Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/instances": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "List Control Instances",
        "operationId": "list_control_instances_api_v1_dq_instances_get",
        "parameters": [
          {
            "name": "domain_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Domain Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "category",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Category",
              "$ref": "#/components/schemas/DqCategory",
              "nullable": true
            }
          },
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Status",
              "$ref": "#/components/schemas/DqControlStatus",
              "nullable": true
            }
          },
          {
            "name": "table_ref",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Table Ref",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/DqControlInstanceOut"
                  },
                  "title": "Response List Control Instances Api V1 Dq Instances Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "dq"
        ],
        "summary": "Create Control Instance",
        "operationId": "create_control_instance_api_v1_dq_instances_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqControlInstanceCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqControlInstanceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/instances/tables": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "List Control Instance Tables",
        "operationId": "list_control_instance_tables_api_v1_dq_instances_tables_get",
        "parameters": [
          {
            "name": "domain_id",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Domain Id"
            }
          },
          {
            "name": "category",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Category",
              "$ref": "#/components/schemas/DqCategory",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "type": "string"
                  },
                  "title": "Response List Control Instance Tables Api V1 Dq Instances Tables Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/dq/instances/{instance_id}": {
      "get": {
        "tags": [
          "dq"
        ],
        "summary": "Get Control Instance",
        "operationId": "get_control_instance_api_v1_dq_instances__instance_id__get",
        "parameters": [
          {
            "name": "instance_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Instance Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqControlInstanceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "patch": {
        "tags": [
          "dq"
        ],
        "summary": "Update Control Instance",
        "operationId": "update_control_instance_api_v1_dq_instances__instance_id__patch",
        "parameters": [
          {
            "name": "instance_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Instance Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/DqControlInstanceUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/DqControlInstanceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "dq"
        ],
        "summary": "Delete Control Instance",
        "operationId": "delete_control_instance_api_v1_dq_instances__instance_id__delete",
        "parameters": [
          {
            "name": "instance_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Instance Id"
            }
          }
        ],
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "title": "Body",
                "$ref": "#/components/schemas/DqControlInstanceUpdate",
                "nullable": true
              }
            }
          }
        },
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/users": {
      "get": {
        "tags": [
          "users"
        ],
        "summary": "List Users",
        "operationId": "list_users_api_v1_users_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/UserListResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/users/{user_id}": {
      "patch": {
        "tags": [
          "users"
        ],
        "summary": "Update User",
        "operationId": "update_user_api_v1_users__user_id__patch",
        "parameters": [
          {
            "name": "user_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "User Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/UserUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/UserOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/users/sync-login": {
      "post": {
        "tags": [
          "users"
        ],
        "summary": "Sync Login",
        "operationId": "sync_login_api_v1_users_sync_login_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/SyncLoginRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SyncLoginResponse"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/roles": {
      "get": {
        "tags": [
          "roles"
        ],
        "summary": "Get Role Matrix",
        "operationId": "get_role_matrix_api_v1_roles_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/RoleMatrixResponse"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/roles/{role}": {
      "patch": {
        "tags": [
          "roles"
        ],
        "summary": "Update Role Permissions",
        "operationId": "update_role_permissions_api_v1_roles__role__patch",
        "parameters": [
          {
            "name": "role",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Role"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/RolePermissionUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "object",
                  "additionalProperties": {
                    "type": "boolean"
                  },
                  "title": "Response Update Role Permissions Api V1 Roles  Role  Patch"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/messaging/inbox": {
      "get": {
        "tags": [
          "messaging"
        ],
        "summary": "List Inbox",
        "operationId": "list_inbox_api_v1_messaging_inbox_get",
        "parameters": [
          {
            "name": "unread_only",
            "in": "query",
            "required": false,
            "schema": {
              "type": "boolean",
              "default": false,
              "title": "Unread Only"
            }
          },
          {
            "name": "severity",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Severity",
              "enum": [
                "info",
                "warning",
                "critical"
              ],
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "type",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Type",
              "type": "string",
              "maxLength": 255,
              "nullable": true
            }
          },
          {
            "name": "limit",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 100,
              "minimum": 1,
              "default": 50,
              "title": "Limit"
            }
          },
          {
            "name": "cursor",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Cursor",
              "type": "string",
              "maxLength": 500,
              "nullable": true
            }
          },
          {
            "name": "x-user-email",
            "in": "header",
            "required": false,
            "schema": {
              "title": "X-User-Email",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/InboxPageOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/messaging/inbox/summary": {
      "get": {
        "tags": [
          "messaging"
        ],
        "summary": "Inbox Summary",
        "operationId": "inbox_summary_api_v1_messaging_inbox_summary_get",
        "parameters": [
          {
            "name": "x-user-email",
            "in": "header",
            "required": false,
            "schema": {
              "title": "X-User-Email",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/InboxSummaryOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/messaging/inbox/read-all": {
      "post": {
        "tags": [
          "messaging"
        ],
        "summary": "Read All",
        "operationId": "read_all_api_v1_messaging_inbox_read_all_post",
        "parameters": [
          {
            "name": "x-user-email",
            "in": "header",
            "required": false,
            "schema": {
              "title": "X-User-Email",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/MarkReadOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/messaging/inbox/{inbox_id}/read": {
      "post": {
        "tags": [
          "messaging"
        ],
        "summary": "Read One",
        "operationId": "read_one_api_v1_messaging_inbox__inbox_id__read_post",
        "parameters": [
          {
            "name": "inbox_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Inbox Id"
            }
          },
          {
            "name": "x-user-email",
            "in": "header",
            "required": false,
            "schema": {
              "title": "X-User-Email",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/MarkReadOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/messaging/events": {
      "post": {
        "tags": [
          "messaging"
        ],
        "summary": "Ingest Event",
        "description": "Accept one CloudEvent (202), or report it as duplicate or suppressed (200).",
        "operationId": "ingest_event_api_v1_messaging_events_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/CloudEvent"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/EventIngestOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/resources": {
      "get": {
        "tags": [
          "tm"
        ],
        "summary": "List Resources",
        "operationId": "list_resources_api_v1_tm_resources_get",
        "parameters": [
          {
            "name": "include_inactive",
            "in": "query",
            "required": false,
            "schema": {
              "type": "boolean",
              "default": false,
              "title": "Include Inactive"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ExternalResourceOut"
                  },
                  "title": "Response List Resources Api V1 Tm Resources Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "tm"
        ],
        "summary": "Create Resource",
        "operationId": "create_resource_api_v1_tm_resources_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ExternalResourceCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ExternalResourceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/resources/{resource_id}": {
      "patch": {
        "tags": [
          "tm"
        ],
        "summary": "Update Resource",
        "operationId": "update_resource_api_v1_tm_resources__resource_id__patch",
        "parameters": [
          {
            "name": "resource_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Resource Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ExternalResourceUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ExternalResourceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "tm"
        ],
        "summary": "Deactivate Resource",
        "operationId": "deactivate_resource_api_v1_tm_resources__resource_id__delete",
        "parameters": [
          {
            "name": "resource_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Resource Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/absences": {
      "get": {
        "tags": [
          "tm"
        ],
        "summary": "List Absences",
        "operationId": "list_absences_api_v1_tm_absences_get",
        "parameters": [
          {
            "name": "resource_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Resource Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "year",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Year",
              "type": "integer",
              "nullable": true
            }
          },
          {
            "name": "month",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Month",
              "type": "integer",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/ResourceAbsenceOut"
                  },
                  "title": "Response List Absences Api V1 Tm Absences Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "tm"
        ],
        "summary": "Create Absence",
        "operationId": "create_absence_api_v1_tm_absences_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/ResourceAbsenceCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ResourceAbsenceOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "tm"
        ],
        "summary": "Delete All Absences",
        "operationId": "delete_all_absences_api_v1_tm_absences_delete",
        "parameters": [
          {
            "name": "confirm",
            "in": "query",
            "required": false,
            "schema": {
              "type": "boolean",
              "description": "Must be true: wipes every absence",
              "default": false,
              "title": "Confirm"
            },
            "description": "Must be true: wipes every absence"
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "object",
                  "additionalProperties": {
                    "type": "integer"
                  },
                  "title": "Response Delete All Absences Api V1 Tm Absences Delete"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/absences/{absence_id}": {
      "delete": {
        "tags": [
          "tm"
        ],
        "summary": "Delete Absence",
        "operationId": "delete_absence_api_v1_tm_absences__absence_id__delete",
        "parameters": [
          {
            "name": "absence_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Absence Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/absences/import-csv": {
      "post": {
        "tags": [
          "tm"
        ],
        "summary": "Import Absences Csv",
        "operationId": "import_absences_csv_api_v1_tm_absences_import_csv_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/CsvAbsenceImportRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/CsvAbsenceImportResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/absences/sync-confluence": {
      "post": {
        "tags": [
          "tm"
        ],
        "summary": "Sync Confluence",
        "description": "Without year/month syncs the whole window (last year → next year).",
        "operationId": "sync_confluence_api_v1_tm_absences_sync_confluence_post",
        "parameters": [
          {
            "name": "year",
            "in": "query",
            "required": false,
            "schema": {
              "description": "With month: sync one month only",
              "title": "Year",
              "type": "integer",
              "nullable": true
            },
            "description": "With month: sync one month only"
          },
          {
            "name": "month",
            "in": "query",
            "required": false,
            "schema": {
              "description": "With year: sync one month only",
              "title": "Month",
              "type": "integer",
              "nullable": true
            },
            "description": "With year: sync one month only"
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SyncResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/tm/costs": {
      "get": {
        "tags": [
          "tm"
        ],
        "summary": "Get Cost Report",
        "operationId": "get_cost_report_api_v1_tm_costs_get",
        "parameters": [
          {
            "name": "year",
            "in": "query",
            "required": true,
            "schema": {
              "type": "integer",
              "title": "Year"
            }
          },
          {
            "name": "month",
            "in": "query",
            "required": true,
            "schema": {
              "type": "integer",
              "title": "Month"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/CostReport"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/test-suites": {
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Create Test Suite",
        "operationId": "create_test_suite_api_v1_test_metrics_test_suites_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TestSuiteCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TestSuiteOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/test-suites/latest/": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Latest Test Suite Version",
        "operationId": "get_latest_test_suite_version_api_v1_test_metrics_test_suites_latest__get",
        "parameters": [
          {
            "name": "test_object",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Test Object"
            }
          },
          {
            "name": "test_object_version",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Object Version",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "test_type",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Type",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TestSuiteOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/test-runs": {
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Create Test Run",
        "operationId": "create_test_run_api_v1_test_metrics_test_runs_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TestRunCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TestRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/test-executions": {
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Create Test Execution",
        "operationId": "create_test_execution_api_v1_test_metrics_test_executions_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "items": {
                  "$ref": "#/components/schemas/TestExecutionCreate"
                },
                "type": "array",
                "title": "Body"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/TestExecutionOut"
                  },
                  "type": "array",
                  "title": "Response Create Test Execution Api V1 Test Metrics Test Executions Post"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Nrts",
        "operationId": "get_nrts_api_v1_test_metrics_nrts_get",
        "parameters": [
          {
            "name": "test_object",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Object",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "origin",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Origin",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "page",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "minimum": 1,
              "default": 1,
              "title": "Page"
            }
          },
          {
            "name": "page_size",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 100,
              "minimum": 1,
              "default": 50,
              "title": "Page Size"
            }
          },
          {
            "name": "revision_result",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Revision Result",
              "$ref": "#/components/schemas/RevisionResultEnum",
              "nullable": true
            }
          },
          {
            "name": "ticket_status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Ticket Status",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "with_tickets",
            "in": "query",
            "required": false,
            "schema": {
              "type": "boolean",
              "default": false,
              "title": "With Tickets"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PaginatedResponse_NrtListObject_"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrt/{id}": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Nrt By Id",
        "operationId": "get_nrt_by_id_api_v1_test_metrics_nrt__id__get",
        "parameters": [
          {
            "name": "id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TestExecutionOut"
                  },
                  "title": "Response Get Nrt By Id Api V1 Test Metrics Nrt  Id  Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/ticket-status/refresh": {
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Refresh Ticket Status",
        "description": "Align the stored Jira status of the tickets linked to the listed runs with Jira.",
        "operationId": "refresh_ticket_status_api_v1_test_metrics_nrts_ticket_status_refresh_post",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TicketStatusRefreshOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/update": {
      "put": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Update Nrt",
        "operationId": "update_nrt_api_v1_test_metrics_nrts_update_put",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/UpdateNrtsObject"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/UpdateNrtsObject"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/flaky-scenarios/save": {
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Save Flaky Scenarios",
        "operationId": "save_flaky_scenarios_api_v1_test_metrics_flaky_scenarios_save_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "items": {
                  "$ref": "#/components/schemas/FlakyScenarioIn"
                },
                "type": "array",
                "title": "Flaky Scenarios"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/FlakyScenarioOut"
                  },
                  "type": "array",
                  "title": "Response Save Flaky Scenarios Api V1 Test Metrics Flaky Scenarios Save Post"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/flaky-scenarios": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Flaky Scenarios",
        "operationId": "get_flaky_scenarios_api_v1_test_metrics_flaky_scenarios_get",
        "parameters": [
          {
            "name": "test_object",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Object",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/FlakyScenarioOut"
                  },
                  "title": "Response Get Flaky Scenarios Api V1 Test Metrics Flaky Scenarios Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts-suites": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "List Suites",
        "operationId": "list_suites_api_v1_test_metrics_nrts_suites_get",
        "parameters": [
          {
            "name": "origin",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Origin",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/NrtWithLatestRunOut"
                  },
                  "title": "Response List Suites Api V1 Test Metrics Nrts Suites Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/pending-runs": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Pending Runs",
        "operationId": "pending_runs_api_v1_test_metrics_pending_runs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PendingRunsOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/avg-pass-rate": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Avg Pass Rate",
        "operationId": "avg_pass_rate_api_v1_test_metrics_avg_pass_rate_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "integer",
                  "title": "Response Avg Pass Rate Api V1 Test Metrics Avg Pass Rate Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/tas/test-runs/{run_id}": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Tas Run",
        "operationId": "get_tas_run_api_v1_test_metrics_tas_test_runs__run_id__get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/NrtListObject"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Delete Run",
        "operationId": "delete_run_api_v1_test_metrics_tas_test_runs__run_id__delete",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/tas/test-runs/{run_id}/scenarios": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "List Tas Run Scenarios",
        "operationId": "list_tas_run_scenarios_api_v1_test_metrics_tas_test_runs__run_id__scenarios_get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/QualityGateScenarioOut"
                  },
                  "title": "Response List Tas Run Scenarios Api V1 Test Metrics Tas Test Runs  Run Id  Scenarios Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/test-runs/{run_id}": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Nrt Run",
        "operationId": "get_nrt_run_api_v1_test_metrics_nrts_test_runs__run_id__get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/NrtListObject"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Delete Run",
        "operationId": "delete_run_api_v1_test_metrics_nrts_test_runs__run_id__delete",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/test-runs/{run_id}/scenarios": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "List Nrt Run Scenarios",
        "operationId": "list_nrt_run_scenarios_api_v1_test_metrics_nrts_test_runs__run_id__scenarios_get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/QualityGateScenarioOut"
                  },
                  "title": "Response List Nrt Run Scenarios Api V1 Test Metrics Nrts Test Runs  Run Id  Scenarios Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/tas/runs": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "List Runs",
        "operationId": "list_runs_api_v1_test_metrics_tas_runs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/QualityGateRunStatus"
                  },
                  "type": "array",
                  "title": "Response List Runs Api V1 Test Metrics Tas Runs Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Launch Tas Run",
        "operationId": "launch_tas_run_api_v1_test_metrics_tas_runs_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/QualityGateRunCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/tas/runs/{correlation_id}": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Run Status",
        "operationId": "get_run_status_api_v1_test_metrics_tas_runs__correlation_id__get",
        "parameters": [
          {
            "name": "correlation_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "pattern": "^[0-9a-f]{32}$",
              "title": "Correlation Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunStatus"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/runs": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "List Runs",
        "operationId": "list_runs_api_v1_test_metrics_nrts_runs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/QualityGateRunStatus"
                  },
                  "type": "array",
                  "title": "Response List Runs Api V1 Test Metrics Nrts Runs Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Launch Nrt Run",
        "operationId": "launch_nrt_run_api_v1_test_metrics_nrts_runs_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/NrtRunCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/runs/{correlation_id}": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Run Status",
        "operationId": "get_run_status_api_v1_test_metrics_nrts_runs__correlation_id__get",
        "parameters": [
          {
            "name": "correlation_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "pattern": "^[0-9a-f]{32}$",
              "title": "Correlation Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunStatus"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-metrics/nrts/launch-options": {
      "get": {
        "tags": [
          "test-metrics"
        ],
        "summary": "Get Nrt Launch Options",
        "operationId": "get_nrt_launch_options_api_v1_test_metrics_nrts_launch_options_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/NrtLaunchOptionsOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/suites/all": {
      "get": {
        "tags": [
          "suites"
        ],
        "summary": "Get Suites",
        "operationId": "get_suites_api_v1_suites_all_get",
        "parameters": [
          {
            "name": "origin",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Origin",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "type": "string"
                  },
                  "title": "Response Get Suites Api V1 Suites All Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/quality-gate/runs": {
      "get": {
        "tags": [
          "quality-gate"
        ],
        "summary": "List Runs",
        "operationId": "list_runs_api_v1_quality_gate_runs_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/QualityGateRunStatus"
                  },
                  "type": "array",
                  "title": "Response List Runs Api V1 Quality Gate Runs Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "quality-gate"
        ],
        "summary": "Launch Run",
        "operationId": "launch_run_api_v1_quality_gate_runs_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/QualityGateRunCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "202": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/quality-gate/suites": {
      "get": {
        "tags": [
          "quality-gate"
        ],
        "summary": "List Suites",
        "operationId": "list_suites_api_v1_quality_gate_suites_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateSuitesOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/quality-gate/runs/{correlation_id}": {
      "get": {
        "tags": [
          "quality-gate"
        ],
        "summary": "Get Run Status",
        "operationId": "get_run_status_api_v1_quality_gate_runs__correlation_id__get",
        "parameters": [
          {
            "name": "correlation_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "pattern": "^qg-[0-9a-f]{32}$",
              "title": "Correlation Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/QualityGateRunStatus"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/quality-gate/test-runs/{run_id}": {
      "delete": {
        "tags": [
          "quality-gate"
        ],
        "summary": "Delete Run",
        "operationId": "delete_run_api_v1_quality_gate_test_runs__run_id__delete",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "get": {
        "tags": [
          "quality-gate"
        ],
        "summary": "Get Run",
        "operationId": "get_run_api_v1_quality_gate_test_runs__run_id__get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/NrtListObject"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/quality-gate/test-runs/{run_id}/scenarios": {
      "get": {
        "tags": [
          "quality-gate"
        ],
        "summary": "List Run Scenarios",
        "operationId": "list_run_scenarios_api_v1_quality_gate_test_runs__run_id__scenarios_get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/QualityGateScenarioOut"
                  },
                  "title": "Response List Run Scenarios Api V1 Quality Gate Test Runs  Run Id  Scenarios Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/scenarios": {
      "get": {
        "tags": [
          "flaky"
        ],
        "summary": "List Scenarios",
        "operationId": "list_scenarios_api_v1_flaky_scenarios_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": false,
            "schema": {
              "$ref": "#/components/schemas/EnvEnum",
              "default": "UAT"
            }
          },
          {
            "name": "test_object",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Object",
              "type": "array",
              "items": {
                "type": "string"
              },
              "nullable": true
            }
          },
          {
            "name": "flag",
            "in": "query",
            "required": false,
            "schema": {
              "enum": [
                "all",
                "flagged",
                "unflagged"
              ],
              "type": "string",
              "default": "all",
              "title": "Flag"
            }
          },
          {
            "name": "min_level",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Min Level",
              "type": "integer",
              "maximum": 5,
              "minimum": 1,
              "nullable": true
            }
          },
          {
            "name": "hint",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Hint",
              "enum": [
                "to_mark",
                "to_unmark",
                "broken"
              ],
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "q",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Q",
              "type": "string",
              "maxLength": 200,
              "nullable": true
            }
          },
          {
            "name": "page",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "minimum": 1,
              "default": 1,
              "title": "Page"
            }
          },
          {
            "name": "page_size",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 200,
              "minimum": 1,
              "default": 50,
              "title": "Page Size"
            }
          },
          {
            "name": "scenario_name",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Scenario Name",
              "type": "array",
              "items": {
                "type": "string"
              },
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PaginatedResponse_FlakyScenarioRowOut_"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/summary": {
      "get": {
        "tags": [
          "flaky"
        ],
        "summary": "Get Summary",
        "operationId": "get_summary_api_v1_flaky_summary_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": false,
            "schema": {
              "$ref": "#/components/schemas/EnvEnum",
              "default": "UAT"
            }
          },
          {
            "name": "test_object",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Test Object",
              "type": "array",
              "items": {
                "type": "string"
              },
              "nullable": true
            }
          },
          {
            "name": "flag",
            "in": "query",
            "required": false,
            "schema": {
              "enum": [
                "all",
                "flagged",
                "unflagged"
              ],
              "type": "string",
              "default": "all",
              "title": "Flag"
            }
          },
          {
            "name": "min_level",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Min Level",
              "type": "integer",
              "maximum": 5,
              "minimum": 1,
              "nullable": true
            }
          },
          {
            "name": "q",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Q",
              "type": "string",
              "maxLength": 200,
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/FlakySummaryOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/scenarios/history": {
      "get": {
        "tags": [
          "flaky"
        ],
        "summary": "Get History",
        "operationId": "get_history_api_v1_flaky_scenarios_history_get",
        "parameters": [
          {
            "name": "env",
            "in": "query",
            "required": true,
            "schema": {
              "$ref": "#/components/schemas/EnvEnum"
            }
          },
          {
            "name": "test_object",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "minLength": 1,
              "title": "Test Object"
            }
          },
          {
            "name": "test_type",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "minLength": 1,
              "title": "Test Type"
            }
          },
          {
            "name": "scenario_name",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "minLength": 1,
              "title": "Scenario Name"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/FlakyHistoryItemOut"
                  },
                  "title": "Response Get History Api V1 Flaky Scenarios History Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/scenarios/flag": {
      "put": {
        "tags": [
          "flaky"
        ],
        "summary": "Set Flag",
        "operationId": "set_flag_api_v1_flaky_scenarios_flag_put",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/FlakyFlagIn"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/FlakyFlagOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/recompute": {
      "post": {
        "tags": [
          "flaky"
        ],
        "summary": "Recompute",
        "operationId": "recompute_api_v1_flaky_recompute_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/FlakyRecomputeIn"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/FlakyRecomputeStatusOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/flaky/recompute/status": {
      "get": {
        "tags": [
          "flaky"
        ],
        "summary": "Get Recompute Status",
        "operationId": "get_recompute_status_api_v1_flaky_recompute_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "title": "Response Get Recompute Status Api V1 Flaky Recompute Status Get",
                  "$ref": "#/components/schemas/FlakyRecomputeStatusOut",
                  "nullable": true
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/meta/openapi": {
      "get": {
        "tags": [
          "meta"
        ],
        "summary": "Get Openapi Spec",
        "description": "The OpenAPI specification of this API, for the portal's API documentation page.\n\nThe built-in `/api/v1/openapi.json` is not part of the specification imported into Azure\nAPIM, so it is not reachable through the gateway: this regular endpoint is.",
        "operationId": "get_openapi_spec_api_v1_meta_openapi_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "additionalProperties": true,
                  "type": "object",
                  "title": "Response Get Openapi Spec Api V1 Meta Openapi Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Scopes",
        "operationId": "list_scopes_api_v1_test_lifecycle_scopes_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/TlScopeOut"
                  },
                  "type": "array",
                  "title": "Response List Scopes Api V1 Test Lifecycle Scopes Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Scope",
        "operationId": "create_scope_api_v1_test_lifecycle_scopes_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlScopeCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Scope",
        "operationId": "update_scope_api_v1_test_lifecycle_scopes__scope_id__patch",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlScopeUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Delete Scope",
        "operationId": "delete_scope_api_v1_test_lifecycle_scopes__scope_id__delete",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlDeleteRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlDeleteResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/order": {
      "put": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Reorder Scopes",
        "description": "Order of the scope cards of an area, as left by drag & drop.",
        "operationId": "reorder_scopes_api_v1_test_lifecycle_scopes_order_put",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlScopeOrder"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/TlScopeOut"
                  },
                  "type": "array",
                  "title": "Response Reorder Scopes Api V1 Test Lifecycle Scopes Order Put"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}/free-feature-numbers": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Scope Free Feature Numbers",
        "description": "Numbers a new feature of the scope can take: the gaps left by deleted features and the\nnext one in sequence.",
        "operationId": "scope_free_feature_numbers_api_v1_test_lifecycle_scopes__scope_id__free_feature_numbers_get",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFreeNumbers"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}/delete-preview": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Scope Delete Preview",
        "operationId": "scope_delete_preview_api_v1_test_lifecycle_scopes__scope_id__delete_preview_get",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlDeletePreview"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Features",
        "operationId": "list_features_api_v1_test_lifecycle_features_get",
        "parameters": [
          {
            "name": "scope_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Scope Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Status",
              "$ref": "#/components/schemas/TlFeatureStatus",
              "nullable": true
            }
          },
          {
            "name": "owner_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Owner Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "tags",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Tags",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlFeatureListItem"
                  },
                  "title": "Response List Features Api V1 Test Lifecycle Features Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Feature",
        "operationId": "create_feature_api_v1_test_lifecycle_features_post",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlFeatureCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/move": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Move Features",
        "description": "Sposta feature in un altro ambito, tutto o niente. Le feature prendono codice, numero e\ntag dell'ambito di arrivo (solo se non sono già sul repo con i codici dell'hub: 409\n`adapt_blocked` con l'elenco).",
        "operationId": "move_features_api_v1_test_lifecycle_features_move_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMoveRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMoveResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/import-preview": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Feature Import Preview",
        "description": "What creating a feature from this file would import. Writes nothing.",
        "operationId": "feature_import_preview_api_v1_test_lifecycle_features_import_preview_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlImportPreviewRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlImportPreview"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/import": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Feature From File",
        "description": "Creates a feature with its draft filled from a feature file (uploaded or on Git).",
        "operationId": "create_feature_from_file_api_v1_test_lifecycle_features_import_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlFeatureImportCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlImportGitResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/delete-preview": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Feature Delete Preview",
        "operationId": "feature_delete_preview_api_v1_test_lifecycle_features__feature_id__delete_preview_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlDeletePreview"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}": {
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Delete Feature",
        "operationId": "delete_feature_api_v1_test_lifecycle_features__feature_id__delete",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlDeleteRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlDeleteResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Feature",
        "operationId": "get_feature_api_v1_test_lifecycle_features__feature_id__get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "actor_email",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Actor Email",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Feature",
        "operationId": "update_feature_api_v1_test_lifecycle_features__feature_id__patch",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlFeatureUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/import-git": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Import Git",
        "description": "Sostituisce gli scenari della bozza con quelli di un feature file su Git (ogni branch).",
        "operationId": "import_git_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__import_git_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlImportGitRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlImportGitResult"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/path-check": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Feature Path Check",
        "description": "Whether a file already exists at `path` on the base branch (a warning, never a block).",
        "operationId": "feature_path_check_api_v1_test_lifecycle_features__feature_id__path_check_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "path",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "maxLength": 500,
              "title": "Path"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlPathCheck"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}/folders": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Scope Folders",
        "description": "Subfolders of the scope's root folder that hold feature files, on the base branch.",
        "operationId": "scope_folders_api_v1_test_lifecycle_scopes__scope_id__folders_get",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScopeFolders"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/category-tags": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Category Tags",
        "description": "Tag suggeriti per gli scenari (catalogo, tag base e tag in uso).",
        "operationId": "list_category_tags_api_v1_test_lifecycle_category_tags_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "type": "string"
                  },
                  "type": "array",
                  "title": "Response List Category Tags Api V1 Test Lifecycle Category Tags Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/free-scenario-numbers": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Feature Free Scenario Numbers",
        "description": "Numbers a new scenario of the feature can take: the gaps left by scenarios removed from\nthe only draft they lived in and the next one in sequence.",
        "operationId": "feature_free_scenario_numbers_api_v1_test_lifecycle_features__feature_id__free_scenario_numbers_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFreeNumbers"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/nrt": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Feature Nrt",
        "description": "Esiti NRT per scenario: ultimo per ambiente, pass rate, flaky.",
        "operationId": "get_feature_nrt_api_v1_test_lifecycle_features__feature_id__nrt_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureNrt"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/nrt/runs/{run_id}/links": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Run Links",
        "description": "Esecuzioni di una run NRT collegate a feature dell'hub.",
        "operationId": "get_run_links_api_v1_test_lifecycle_nrt_runs__run_id__links_get",
        "parameters": [
          {
            "name": "run_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Run Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlNrtRunLink"
                  },
                  "title": "Response Get Run Links Api V1 Test Lifecycle Nrt Runs  Run Id  Links Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Revision",
        "operationId": "update_revision_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__patch",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlRevisionUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRevisionOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/scenarios": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Add Scenario",
        "operationId": "add_scenario_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__scenarios_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlScenarioCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScenarioOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/scenarios/{scenario_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Scenario",
        "operationId": "update_scenario_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__scenarios__scenario_id__patch",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          },
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlScenarioUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScenarioOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Remove Scenario",
        "description": "Toglie lo scenario dalla revisione; il numero resta consumato. Ritorna la revisione.",
        "operationId": "remove_scenario_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__scenarios__scenario_id__delete",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          },
          {
            "name": "scenario_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scenario Id"
            }
          },
          {
            "name": "actor_email",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Actor Email"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRevisionOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/tag-cleanup": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Tag Cleanup",
        "description": "Scenari che portano tag di test-type (@e2e, @integration, @api) e cosa si propone.",
        "operationId": "get_tag_cleanup_api_v1_test_lifecycle_features__feature_id__tag_cleanup_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlTagCleanup"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Apply Tag Cleanup",
        "description": "Toglie i tag di test-type dagli scenari della bozza e imposta quello del file.",
        "operationId": "apply_tag_cleanup_api_v1_test_lifecycle_features__feature_id__tag_cleanup_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlTagCleanupApply"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/transitions": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Transition Revision",
        "description": "Transizione di workflow. Bloccata -> 409 con `reasons`.\n\nAttore non abilitato -> 403: `not_reviewer` (approva, richiedi modifiche, riporta in review)\noppure `not_owner` (ritira in bozza). `withdraw_approval` è 409 se la PR è già mergiata o se\nla pubblicazione della PR è in corso.\n\n`request_changes` senza nota è bloccata con 409 `transition_not_allowed` (nessuna\nvalidazione di schema: la nota è obbligatoria solo per quell'azione). Una nota oltre\n5000 caratteri (come i commenti) è rifiutata con 422 dallo schema.",
        "operationId": "transition_revision_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__transitions_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlTransitionRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/jira/design-task": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Jira Design Task",
        "description": "Crea (o ritrova) il task Jira di progettazione: revisione in bozza, chiave vuota.",
        "operationId": "create_jira_design_task_api_v1_test_lifecycle_features__feature_id__jira_design_task_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlJiraActorRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/jira/impl-task": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Jira Impl Task",
        "description": "Crea (o ritrova) il task Jira di implementazione: feature approvata, chiave vuota.",
        "operationId": "create_jira_impl_task_api_v1_test_lifecycle_features__feature_id__jira_impl_task_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlJiraActorRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}/jira/epic": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Scope Jira Epic",
        "description": "Crea (o ritrova per titolo) l'Epic QA dell'ambito su Jira e la collega.",
        "operationId": "create_scope_jira_epic_api_v1_test_lifecycle_scopes__scope_id__jira_epic_post",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlJiraActorRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/jira/epics": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Search Jira Epics",
        "description": "Epic del progetto QA per il selettore dell'ambito (testo vuoto: le più recenti).",
        "operationId": "search_jira_epics_api_v1_test_lifecycle_jira_epics_get",
        "parameters": [
          {
            "name": "q",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "default": "",
              "title": "Q"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlJiraLink"
                  },
                  "title": "Response Search Jira Epics Api V1 Test Lifecycle Jira Epics Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/jira/epics/{key}": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Verify Jira Epic",
        "description": "Checks a QA Epic key before it is saved on a scope: 422 `jira_issue_not_found` or\n`jira_not_an_epic` when certain; `verified=false` when Jira cannot be reached.",
        "operationId": "verify_jira_epic_api_v1_test_lifecycle_jira_epics__key__get",
        "parameters": [
          {
            "name": "key",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "maxLength": 64,
              "title": "Key"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlJiraLink"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/jira/refresh": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Refresh Jira",
        "description": "Rilegge da Jira lo stato dei task collegati (Jira non configurato -> 503).",
        "operationId": "refresh_jira_api_v1_test_lifecycle_features__feature_id__jira_refresh_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlJiraActorRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/rebase": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Rebase",
        "description": "Confronto a tre vie (base / Git / bozza) per metadati e scenari.",
        "operationId": "get_rebase_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__rebase_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRebaseView"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Apply Rebase",
        "description": "Riallinea la bozza alla versione pubblicata. Conflitti senza scelta -> 409\n`rebase_required` con l'elenco; bozza non superata -> 409 `rebase_not_needed`.",
        "operationId": "apply_rebase_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__rebase_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlRebaseApply"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/pr": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Publish Revision Pr",
        "description": "(Ri)prova la creazione di branch, feature file e PR (permesso UI manage:tl_git o\nedit:tl_feature). Senza token 503; errore GitHub 502 (salvato anche in `pr_error`).",
        "operationId": "publish_revision_pr_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__pr_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlPrRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/git-sync": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Branch Sync",
        "description": "Confronto della bozza con il suo branch di lavoro. Non scrive mai; un guasto di Git è\nuno stato (`unreachable`, `not_configured`), mai un errore.",
        "operationId": "get_branch_sync_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__git_sync_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlBranchSync"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/git-sync/push": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Push Branch Sync",
        "description": "\"Salva tutti\": un commit del feature file sul branch di lavoro (solo bozze). Se il file\nsul branch è cambiato: 409 `repo_changed`, salvo `overwrite`. Senza token 503.",
        "operationId": "push_branch_sync_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__git_sync_push_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlBranchPush"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlBranchSync"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/git-sync/pull": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Pull Branch Sync",
        "description": "\"Accetta dal repo\": sostituisce il contenuto della bozza con il file del branch (solo\nbozze). File non leggibile 422 `import_parse_error`; file assente 404.",
        "operationId": "pull_branch_sync_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__git_sync_pull_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlBranchPull"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlFeatureDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/git/sync": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Git Sync",
        "description": "Sincronizza ora (permesso UI manage:tl_git). 409 se già in corso, 503 senza token,\n502 per errori GitHub (salvato anche in `last_error`).",
        "operationId": "git_sync_api_v1_test_lifecycle_git_sync_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlPrRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlGitSyncSummaryOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/git/status": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Git Status",
        "operationId": "git_status_api_v1_test_lifecycle_git_status_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlGitStatusOut"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/history": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Feature History",
        "operationId": "feature_history_api_v1_test_lifecycle_features__feature_id__history_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlHistoryItem"
                  },
                  "title": "Response Feature History Api V1 Test Lifecycle Features  Feature Id  History Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/versions/{version_id}": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Version",
        "operationId": "get_version_api_v1_test_lifecycle_features__feature_id__versions__version_id__get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "version_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Version Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlVersionOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/comments": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Comments",
        "operationId": "list_comments_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__comments_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlCommentOut"
                  },
                  "title": "Response List Comments Api V1 Test Lifecycle Features  Feature Id  Revisions  Revision Id  Comments Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Add Comment",
        "operationId": "add_comment_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__comments_post",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlCommentCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlCommentOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/comments/{comment_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Resolve Comment",
        "operationId": "resolve_comment_api_v1_test_lifecycle_comments__comment_id__patch",
        "parameters": [
          {
            "name": "comment_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Comment Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlCommentResolve"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlCommentOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/features/{feature_id}/revisions/{revision_id}/preview": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Preview Revision",
        "operationId": "preview_revision_api_v1_test_lifecycle_features__feature_id__revisions__revision_id__preview_get",
        "parameters": [
          {
            "name": "feature_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Feature Id"
            }
          },
          {
            "name": "revision_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Revision Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlPreviewOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/gherkin/validate": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Validate Gherkin",
        "description": "Validazione live di un blocco di step: pura, nessuna dipendenza dal DB.",
        "operationId": "validate_gherkin_api_v1_test_lifecycle_gherkin_validate_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlGherkinValidateRequest"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlGherkinValidateOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/issues": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Issues",
        "operationId": "list_issues_api_v1_test_lifecycle_issues_get",
        "parameters": [
          {
            "name": "status",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Status",
              "$ref": "#/components/schemas/TlIssueStatus",
              "nullable": true
            }
          },
          {
            "name": "feature_id",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Feature Id",
              "type": "string",
              "format": "uuid",
              "nullable": true
            }
          },
          {
            "name": "kind",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Kind",
              "$ref": "#/components/schemas/TlIssueKind",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlIssueOut"
                  },
                  "title": "Response List Issues Api V1 Test Lifecycle Issues Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/issues/{issue_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Issue",
        "operationId": "update_issue_api_v1_test_lifecycle_issues__issue_id__patch",
        "parameters": [
          {
            "name": "issue_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Issue Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlIssueUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlIssueOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/issues/{issue_id}/import": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Import Issue File",
        "description": "Imports the feature file of an `unmanaged_file` / `unknown_feature_code` issue into the\nhub; a file without the hub's header gets an alignment pull request.",
        "operationId": "import_issue_file_api_v1_test_lifecycle_issues__issue_id__import_post",
        "parameters": [
          {
            "name": "issue_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Issue Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlAdoptRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlAdoptOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/issues/{issue_id}/restore-header": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Restore Issue Header",
        "description": "Opens the pull request that gives a managed file its `# qa-hub:` header back.",
        "operationId": "restore_issue_header_api_v1_test_lifecycle_issues__issue_id__restore_header_post",
        "parameters": [
          {
            "name": "issue_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Issue Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlIssueActor"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRestoreHeaderOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/steps": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Search Steps",
        "description": "Autocompletamento step: prefisso, poi sottostringa; a parità implementati e più usati.",
        "operationId": "search_steps_api_v1_test_lifecycle_steps_get",
        "parameters": [
          {
            "name": "q",
            "in": "query",
            "required": false,
            "schema": {
              "type": "string",
              "default": "",
              "title": "Q"
            }
          },
          {
            "name": "keyword",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Keyword",
              "enum": [
                "given",
                "when",
                "then"
              ],
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "limit",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 50,
              "minimum": 1,
              "default": 10,
              "title": "Limit"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlStepPhraseOut"
                  },
                  "title": "Response Search Steps Api V1 Test Lifecycle Steps Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Get Migration",
        "operationId": "get_migration_api_v1_test_lifecycle_migration_get",
        "parameters": [
          {
            "name": "actor_email",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Actor Email"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationSummary"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/analyze": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Analyze",
        "description": "Legge pagine FEAT e feature file e ricostruisce le proposte (nessuna scrittura esterna).",
        "operationId": "analyze_api_v1_test_lifecycle_migration_analyze_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationActor"
              }
            }
          },
          "required": true
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationSummary"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/items": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Items",
        "operationId": "list_items_api_v1_test_lifecycle_migration_items_get",
        "parameters": [
          {
            "name": "actor_email",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Actor Email"
            }
          },
          {
            "name": "scope_code",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Scope Code",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "decision",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Decision",
              "type": "string",
              "nullable": true
            }
          },
          {
            "name": "problem",
            "in": "query",
            "required": false,
            "schema": {
              "title": "Problem",
              "type": "string",
              "nullable": true
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlMigrationItemOut"
                  },
                  "title": "Response List Items Api V1 Test Lifecycle Migration Items Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/items/{item_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Patch Item",
        "operationId": "patch_item_api_v1_test_lifecycle_migration_items__item_id__patch",
        "parameters": [
          {
            "name": "item_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Item Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationItemPatch"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationItemOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/tags/{name}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Patch Tag",
        "operationId": "patch_tag_api_v1_test_lifecycle_migration_tags__name__patch",
        "parameters": [
          {
            "name": "name",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Name"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationTagPatch"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationSummary"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/scopes/{scope_code}/execute": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Execute",
        "description": "Crea le feature confermate dell'ambito, aggiorna Confluence (se abilitato), apre la PR.",
        "operationId": "execute_api_v1_test_lifecycle_migration_scopes__scope_code__execute_post",
        "parameters": [
          {
            "name": "scope_code",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Scope Code"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationActor"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/scopes/{scope_code}/retry-pr": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Retry Pr",
        "operationId": "retry_pr_api_v1_test_lifecycle_migration_scopes__scope_code__retry_pr_post",
        "parameters": [
          {
            "name": "scope_code",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Scope Code"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationActor"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/migration/scopes/{scope_code}/retry-confluence": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Retry Confluence",
        "operationId": "retry_confluence_api_v1_test_lifecycle_migration_scopes__scope_code__retry_confluence_post",
        "parameters": [
          {
            "name": "scope_code",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "title": "Scope Code"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlMigrationActor"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlMigrationScopeOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Test Objects",
        "operationId": "list_test_objects_api_v1_test_lifecycle_test_objects_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/TlTestObjectOut"
                  },
                  "type": "array",
                  "title": "Response List Test Objects Api V1 Test Lifecycle Test Objects Get"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Declare Test Object",
        "description": "Declares a test object before any test result carries its name.",
        "operationId": "declare_test_object_api_v1_test_lifecycle_test_objects_post",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlTestObjectCreate"
              }
            }
          },
          "required": true
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlTestObjectOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects/{test_object_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Patch Test Object",
        "operationId": "patch_test_object_api_v1_test_lifecycle_test_objects__test_object_id__patch",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlTestObjectPatch"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlTestObjectOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Delete Test Object",
        "description": "Deletes a traceability object that has no scope, requirement nor document.",
        "operationId": "delete_test_object_api_v1_test_lifecycle_test_objects__test_object_id__delete",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects/{test_object_id}/requirements": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Requirements",
        "operationId": "list_requirements_api_v1_test_lifecycle_test_objects__test_object_id__requirements_get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlRequirementOut"
                  },
                  "title": "Response List Requirements Api V1 Test Lifecycle Test Objects  Test Object Id  Requirements Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Create Requirement",
        "operationId": "create_requirement_api_v1_test_lifecycle_test_objects__test_object_id__requirements_post",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlRequirementCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRequirementOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/scopes/{scope_id}/requirements": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Scope Requirements",
        "description": "Requirements the scenarios of a scope can carry (those of its test object).",
        "operationId": "list_scope_requirements_api_v1_test_lifecycle_scopes__scope_id__requirements_get",
        "parameters": [
          {
            "name": "scope_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Scope Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlRequirementOut"
                  },
                  "title": "Response List Scope Requirements Api V1 Test Lifecycle Scopes  Scope Id  Requirements Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/requirements/{requirement_id}": {
      "patch": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Update Requirement",
        "operationId": "update_requirement_api_v1_test_lifecycle_requirements__requirement_id__patch",
        "parameters": [
          {
            "name": "requirement_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Requirement Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlRequirementUpdate"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRequirementOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Delete Requirement",
        "operationId": "delete_requirement_api_v1_test_lifecycle_requirements__requirement_id__delete",
        "parameters": [
          {
            "name": "requirement_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Requirement Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/requirements/{requirement_id}/links": {
      "put": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Set Requirement Links",
        "operationId": "set_requirement_links_api_v1_test_lifecycle_requirements__requirement_id__links_put",
        "parameters": [
          {
            "name": "requirement_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Requirement Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlRequirementLinkSet"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRequirementOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/requirements/{requirement_id}/waive": {
      "put": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Waive Requirement",
        "operationId": "waive_requirement_api_v1_test_lifecycle_requirements__requirement_id__waive_put",
        "parameters": [
          {
            "name": "requirement_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Requirement Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlWaive"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRequirementOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/requirements/{requirement_id}/acknowledge": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Acknowledge Requirement",
        "operationId": "acknowledge_requirement_api_v1_test_lifecycle_requirements__requirement_id__acknowledge_post",
        "parameters": [
          {
            "name": "requirement_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Requirement Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlRequirementOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects/{test_object_id}/documents": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Documents",
        "operationId": "list_documents_api_v1_test_lifecycle_test_objects__test_object_id__documents_get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlDocumentOut"
                  },
                  "title": "Response List Documents Api V1 Test Lifecycle Test Objects  Test Object Id  Documents Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      },
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Add Document",
        "operationId": "add_document_api_v1_test_lifecycle_test_objects__test_object_id__documents_post",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlDocumentCreate"
              }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlDocumentOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/documents/{document_id}/sync": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Sync Document",
        "operationId": "sync_document_api_v1_test_lifecycle_documents__document_id__sync_post",
        "parameters": [
          {
            "name": "document_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Document Id"
            }
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/TlSyncRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlSyncOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/documents/{document_id}": {
      "delete": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Delete Document",
        "operationId": "delete_document_api_v1_test_lifecycle_documents__document_id__delete",
        "parameters": [
          {
            "name": "document_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Document Id"
            }
          }
        ],
        "responses": {
          "204": {
            "description": "Successful Response"
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects/{test_object_id}/syncs": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "List Syncs",
        "operationId": "list_syncs_api_v1_test_lifecycle_test_objects__test_object_id__syncs_get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlSyncOut"
                  },
                  "title": "Response List Syncs Api V1 Test Lifecycle Test Objects  Test Object Id  Syncs Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/syncs/{sync_id}/acknowledge": {
      "post": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Acknowledge Sync",
        "operationId": "acknowledge_sync_api_v1_test_lifecycle_syncs__sync_id__acknowledge_post",
        "parameters": [
          {
            "name": "sync_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Sync Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlSyncOut"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/test-objects/{test_object_id}/link-suggestions": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Link Suggestions",
        "operationId": "link_suggestions_api_v1_test_lifecycle_test_objects__test_object_id__link_suggestions_get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/TlLinkSuggestion"
                  },
                  "title": "Response Link Suggestions Api V1 Test Lifecycle Test Objects  Test Object Id  Link Suggestions Get"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/traceability": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Traceability Cards",
        "operationId": "traceability_cards_api_v1_test_lifecycle_traceability_get",
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "items": {
                    "$ref": "#/components/schemas/TlTraceCard"
                  },
                  "type": "array",
                  "title": "Response Traceability Cards Api V1 Test Lifecycle Traceability Get"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/traceability/{test_object_id}": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Traceability Detail",
        "operationId": "traceability_detail_api_v1_test_lifecycle_traceability__test_object_id__get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TlTraceDetail"
                }
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    },
    "/api/v1/test-lifecycle/traceability/{test_object_id}/csv": {
      "get": {
        "tags": [
          "test-lifecycle"
        ],
        "summary": "Traceability Csv",
        "operationId": "traceability_csv_api_v1_test_lifecycle_traceability__test_object_id__csv_get",
        "parameters": [
          {
            "name": "test_object_id",
            "in": "path",
            "required": true,
            "schema": {
              "type": "string",
              "format": "uuid",
              "title": "Test Object Id"
            }
          }
        ],
        "responses": {
          "200": {
            "description": "Successful Response",
            "content": {
              "application/json": {
                "schema": {}
              }
            }
          },
          "422": {
            "description": "Validation Error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/HTTPValidationError"
                }
              }
            }
          }
        }
      }
    }
  },
  "components": {
    "schemas": {
      "ActionCatalogEntry": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "category": {
            "type": "string",
            "title": "Category"
          }
        },
        "type": "object",
        "required": [
          "key",
          "label",
          "category"
        ],
        "title": "ActionCatalogEntry"
      },
      "ApimComponentApi": {
        "properties": {
          "env": {
            "type": "string",
            "title": "Env"
          },
          "id": {
            "type": "string",
            "title": "Id"
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "path": {
            "title": "Path",
            "type": "string",
            "nullable": true
          },
          "ver": {
            "title": "Ver",
            "type": "string",
            "nullable": true
          },
          "products": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Products"
          },
          "srcs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Srcs"
          },
          "diff": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Diff"
          },
          "defined_here": {
            "type": "boolean",
            "title": "Defined Here"
          }
        },
        "type": "object",
        "required": [
          "env",
          "id",
          "products",
          "srcs",
          "diff",
          "defined_here"
        ],
        "title": "ApimComponentApi"
      },
      "ApimRunOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "trigger": {
            "type": "string",
            "title": "Trigger"
          },
          "triggered_by": {
            "title": "Triggered By",
            "type": "string",
            "nullable": true
          },
          "started_at": {
            "type": "string",
            "format": "date-time",
            "title": "Started At"
          },
          "finished_at": {
            "title": "Finished At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "stats": {
            "additionalProperties": true,
            "type": "object",
            "title": "Stats"
          },
          "error": {
            "title": "Error",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "trigger",
          "started_at",
          "status",
          "stats"
        ],
        "title": "ApimRunOut"
      },
      "ApimRunsOut": {
        "properties": {
          "code": {
            "$ref": "#/components/schemas/ApimRunOut",
            "nullable": true
          },
          "live": {
            "$ref": "#/components/schemas/ApimRunOut",
            "nullable": true
          },
          "live_enabled": {
            "type": "boolean",
            "title": "Live Enabled"
          }
        },
        "type": "object",
        "required": [
          "live_enabled"
        ],
        "title": "ApimRunsOut"
      },
      "ApimSyncRequest": {
        "properties": {
          "kind": {
            "type": "string",
            "enum": [
              "code",
              "live"
            ],
            "title": "Kind",
            "default": "code"
          },
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "ApimSyncRequest"
      },
      "ApimViewOut": {
        "properties": {
          "apis": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Apis"
          },
          "products": {
            "additionalProperties": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "object",
            "title": "Products"
          },
          "services": {
            "additionalProperties": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "object",
            "title": "Services"
          },
          "live": {
            "additionalProperties": true,
            "type": "object",
            "title": "Live"
          },
          "meta": {
            "additionalProperties": true,
            "type": "object",
            "title": "Meta"
          }
        },
        "type": "object",
        "required": [
          "apis",
          "products",
          "services",
          "live",
          "meta"
        ],
        "title": "ApimViewOut",
        "description": "Merged view of one environment; items keep the shape documented in\ndocs/ea-map/DESIGN-apim.md (APIs, products and services with sources and differences)."
      },
      "ApplicationDetailOut": {
        "properties": {
          "application": {
            "$ref": "#/components/schemas/ApplicationRowOut"
          },
          "product_name": {
            "type": "string",
            "title": "Product Name"
          },
          "history": {
            "additionalProperties": {
              "items": {
                "$ref": "#/components/schemas/DeployEventOut"
              },
              "type": "array"
            },
            "propertyNames": {
              "enum": [
                "REPO",
                "DEV",
                "UAT",
                "PROD"
              ]
            },
            "type": "object",
            "title": "History"
          }
        },
        "type": "object",
        "required": [
          "application",
          "product_name",
          "history"
        ],
        "title": "ApplicationDetailOut"
      },
      "ApplicationIn": {
        "properties": {
          "product_id": {
            "type": "string",
            "format": "uuid",
            "title": "Product Id"
          },
          "name": {
            "type": "string",
            "minLength": 1,
            "title": "Name"
          },
          "product_key": {
            "type": "string",
            "minLength": 1,
            "title": "Product Key"
          },
          "repository": {
            "type": "string",
            "minLength": 1,
            "pattern": "^[A-Za-z0-9._-]+$",
            "title": "Repository"
          },
          "pipeline_url": {
            "title": "Pipeline Url",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "runtime": {
            "type": "string",
            "enum": [
              "AKS",
              "AZ"
            ],
            "title": "Runtime"
          },
          "ci": {
            "type": "string",
            "enum": [
              "GHA",
              "AZDO"
            ],
            "title": "Ci"
          },
          "kind": {
            "type": "string",
            "enum": [
              "backend",
              "frontend"
            ],
            "title": "Kind",
            "default": "backend"
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "ea_node_id": {
            "title": "Ea Node Id",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "hidden": {
            "type": "boolean",
            "title": "Hidden",
            "default": false
          },
          "version_source": {
            "type": "string",
            "enum": [
              "AUTO",
              "MANUAL"
            ],
            "title": "Version Source",
            "default": "AUTO"
          },
          "manual_versions": {
            "$ref": "#/components/schemas/ManualVersionsIn",
            "nullable": true
          },
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "product_id",
          "name",
          "product_key",
          "repository",
          "runtime",
          "ci",
          "user"
        ],
        "title": "ApplicationIn"
      },
      "ApplicationOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "product_id": {
            "type": "string",
            "format": "uuid",
            "title": "Product Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "product_key": {
            "type": "string",
            "title": "Product Key"
          },
          "repository": {
            "type": "string",
            "title": "Repository"
          },
          "pipeline_url": {
            "title": "Pipeline Url",
            "type": "string",
            "nullable": true
          },
          "runtime": {
            "type": "string",
            "title": "Runtime"
          },
          "ci": {
            "type": "string",
            "title": "Ci"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "nullable": true
          },
          "ea_node_id": {
            "title": "Ea Node Id",
            "type": "string",
            "nullable": true
          },
          "hidden": {
            "type": "boolean",
            "title": "Hidden"
          },
          "version_source": {
            "type": "string",
            "title": "Version Source"
          },
          "manual_versions": {
            "title": "Manual Versions",
            "additionalProperties": {
              "type": "string",
              "nullable": true
            },
            "propertyNames": {
              "enum": [
                "DEV",
                "UAT",
                "PROD"
              ]
            },
            "type": "object",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "product_id",
          "name",
          "product_key",
          "repository",
          "pipeline_url",
          "runtime",
          "ci",
          "kind",
          "test_object",
          "ea_node_id",
          "hidden",
          "version_source"
        ],
        "title": "ApplicationOut"
      },
      "ApplicationPatch": {
        "properties": {
          "product_id": {
            "title": "Product Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "product_key": {
            "title": "Product Key",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "repository": {
            "title": "Repository",
            "type": "string",
            "minLength": 1,
            "pattern": "^[A-Za-z0-9._-]+$",
            "nullable": true
          },
          "pipeline_url": {
            "title": "Pipeline Url",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "runtime": {
            "title": "Runtime",
            "type": "string",
            "enum": [
              "AKS",
              "AZ"
            ],
            "nullable": true
          },
          "ci": {
            "title": "Ci",
            "type": "string",
            "enum": [
              "GHA",
              "AZDO"
            ],
            "nullable": true
          },
          "kind": {
            "title": "Kind",
            "type": "string",
            "enum": [
              "backend",
              "frontend"
            ],
            "nullable": true
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "ea_node_id": {
            "title": "Ea Node Id",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "hidden": {
            "title": "Hidden",
            "type": "boolean",
            "nullable": true
          },
          "version_source": {
            "title": "Version Source",
            "type": "string",
            "enum": [
              "AUTO",
              "MANUAL"
            ],
            "nullable": true
          },
          "manual_versions": {
            "$ref": "#/components/schemas/ManualVersionsIn",
            "nullable": true
          },
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "user"
        ],
        "title": "ApplicationPatch",
        "description": "Partial update: only the fields actually sent are changed (nullable ones may be cleared)."
      },
      "ApplicationRowOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "product_id": {
            "type": "string",
            "format": "uuid",
            "title": "Product Id"
          },
          "product_key": {
            "type": "string",
            "title": "Product Key"
          },
          "repository": {
            "type": "string",
            "title": "Repository"
          },
          "pipeline_url": {
            "title": "Pipeline Url",
            "type": "string",
            "nullable": true
          },
          "runtime": {
            "type": "string",
            "title": "Runtime"
          },
          "ci": {
            "type": "string",
            "title": "Ci"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "nullable": true
          },
          "ea_node_id": {
            "title": "Ea Node Id",
            "type": "string",
            "nullable": true
          },
          "version_source": {
            "type": "string",
            "title": "Version Source"
          },
          "hidden": {
            "type": "boolean",
            "title": "Hidden"
          },
          "repo": {
            "$ref": "#/components/schemas/CellOut",
            "nullable": true
          },
          "envs": {
            "additionalProperties": {
              "$ref": "#/components/schemas/CellOut",
              "nullable": true
            },
            "propertyNames": {
              "enum": [
                "DEV",
                "UAT",
                "PROD"
              ]
            },
            "type": "object",
            "title": "Envs"
          },
          "flags": {
            "items": {
              "type": "string",
              "enum": [
                "ALIGNED",
                "DRIFT",
                "UNREACHABLE",
                "UNTESTED",
                "UNDER_QA"
              ]
            },
            "type": "array",
            "title": "Flags"
          },
          "stack": {
            "$ref": "#/components/schemas/StackOut",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "name",
          "product_id",
          "product_key",
          "repository",
          "pipeline_url",
          "runtime",
          "ci",
          "kind",
          "test_object",
          "ea_node_id",
          "version_source",
          "hidden",
          "repo",
          "envs",
          "flags"
        ],
        "title": "ApplicationRowOut"
      },
      "AreaGroupOut": {
        "properties": {
          "area": {
            "type": "string",
            "title": "Area"
          },
          "products": {
            "items": {
              "$ref": "#/components/schemas/ProductGroupOut"
            },
            "type": "array",
            "title": "Products"
          }
        },
        "type": "object",
        "required": [
          "area",
          "products"
        ],
        "title": "AreaGroupOut"
      },
      "AssistantConfig": {
        "properties": {
          "provider": {
            "type": "string",
            "enum": [
              "gemini",
              "groq"
            ],
            "title": "Provider",
            "default": "gemini"
          },
          "gemini_model": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "Gemini Model",
            "default": "gemini-3.8-flash"
          },
          "groq_model": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "Groq Model",
            "default": "openai/gpt-oss-120b"
          },
          "fallback_enabled": {
            "type": "boolean",
            "title": "Fallback Enabled",
            "default": false
          }
        },
        "additionalProperties": false,
        "type": "object",
        "title": "AssistantConfig"
      },
      "AssistantSettingsOut": {
        "properties": {
          "provider": {
            "type": "string",
            "enum": [
              "gemini",
              "groq"
            ],
            "title": "Provider",
            "default": "gemini"
          },
          "gemini_model": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "Gemini Model",
            "default": "gemini-3.8-flash"
          },
          "groq_model": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "Groq Model",
            "default": "openai/gpt-oss-120b"
          },
          "fallback_enabled": {
            "type": "boolean",
            "title": "Fallback Enabled",
            "default": false
          },
          "configured": {
            "additionalProperties": {
              "type": "boolean"
            },
            "propertyNames": {
              "enum": [
                "gemini",
                "groq"
              ]
            },
            "type": "object",
            "title": "Configured"
          }
        },
        "additionalProperties": false,
        "type": "object",
        "required": [
          "configured"
        ],
        "title": "AssistantSettingsOut"
      },
      "Body_parse_file_api_v1_bdd_parse_file_post": {
        "properties": {
          "source_type": {
            "type": "string",
            "title": "Source Type"
          },
          "file": {
            "type": "string",
            "contentMediaType": "application/octet-stream",
            "title": "File"
          }
        },
        "type": "object",
        "required": [
          "source_type",
          "file"
        ],
        "title": "Body_parse_file_api_v1_bdd_parse_file_post"
      },
      "CellOut": {
        "properties": {
          "version": {
            "title": "Version",
            "type": "string",
            "nullable": true
          },
          "read_status": {
            "type": "string",
            "title": "Read Status"
          },
          "error_detail": {
            "title": "Error Detail",
            "type": "string",
            "nullable": true
          },
          "checked_at": {
            "type": "string",
            "format": "date-time",
            "title": "Checked At"
          },
          "last_ok_at": {
            "title": "Last Ok At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "version_since": {
            "title": "Version Since",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "drift": {
            "$ref": "#/components/schemas/Drift",
            "nullable": true
          },
          "tests": {
            "items": {
              "$ref": "#/components/schemas/RunRefOut"
            },
            "type": "array",
            "title": "Tests",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "version",
          "read_status",
          "error_detail",
          "checked_at",
          "last_ok_at",
          "version_since"
        ],
        "title": "CellOut"
      },
      "ChangeItemOut": {
        "properties": {
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "number": {
            "title": "Number",
            "type": "integer",
            "nullable": true
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "author": {
            "title": "Author",
            "type": "string",
            "nullable": true
          },
          "url": {
            "type": "string",
            "title": "Url"
          }
        },
        "type": "object",
        "required": [
          "kind",
          "number",
          "title",
          "author",
          "url"
        ],
        "title": "ChangeItemOut"
      },
      "ChangeSummaryOut": {
        "properties": {
          "status": {
            "type": "string",
            "enum": [
              "OK",
              "UNAVAILABLE",
              "ERROR",
              "PENDING"
            ],
            "title": "Status"
          },
          "direction": {
            "title": "Direction",
            "type": "string",
            "nullable": true
          },
          "items": {
            "items": {
              "$ref": "#/components/schemas/ChangeItemOut"
            },
            "type": "array",
            "title": "Items"
          },
          "total_commits": {
            "type": "integer",
            "title": "Total Commits"
          },
          "truncated": {
            "type": "boolean",
            "title": "Truncated"
          },
          "compare_url": {
            "title": "Compare Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "status",
          "direction",
          "items",
          "total_commits",
          "truncated",
          "compare_url"
        ],
        "title": "ChangeSummaryOut"
      },
      "CheckIn": {
        "properties": {
          "product_key": {
            "type": "string",
            "minLength": 1,
            "title": "Product Key"
          },
          "repository": {
            "type": "string",
            "minLength": 1,
            "pattern": "^[A-Za-z0-9._-]+$",
            "title": "Repository"
          },
          "repo_only": {
            "type": "boolean",
            "title": "Repo Only",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "product_key",
          "repository"
        ],
        "title": "CheckIn"
      },
      "CheckOut": {
        "properties": {
          "repo": {
            "$ref": "#/components/schemas/CheckTargetOut"
          },
          "envs": {
            "additionalProperties": {
              "$ref": "#/components/schemas/CheckTargetOut"
            },
            "type": "object",
            "title": "Envs"
          }
        },
        "type": "object",
        "required": [
          "repo",
          "envs"
        ],
        "title": "CheckOut"
      },
      "CheckTargetOut": {
        "properties": {
          "ok": {
            "type": "boolean",
            "title": "Ok"
          },
          "version": {
            "title": "Version",
            "type": "string",
            "nullable": true
          },
          "detail": {
            "title": "Detail",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "ok",
          "version",
          "detail"
        ],
        "title": "CheckTargetOut"
      },
      "CloudEvent": {
        "properties": {
          "specversion": {
            "type": "string",
            "const": "1.0",
            "title": "Specversion",
            "default": "1.0"
          },
          "id": {
            "type": "string",
            "title": "Id"
          },
          "source": {
            "type": "string",
            "title": "Source"
          },
          "type": {
            "type": "string",
            "title": "Type"
          },
          "subject": {
            "title": "Subject",
            "type": "string",
            "nullable": true
          },
          "time": {
            "type": "string",
            "format": "date-time",
            "title": "Time"
          },
          "datacontenttype": {
            "type": "string",
            "const": "application/json",
            "title": "Datacontenttype",
            "default": "application/json"
          },
          "data": {
            "additionalProperties": true,
            "type": "object",
            "title": "Data"
          },
          "severity": {
            "type": "string",
            "enum": [
              "info",
              "warning",
              "critical"
            ],
            "title": "Severity"
          },
          "product": {
            "title": "Product",
            "type": "string",
            "nullable": true
          },
          "environment": {
            "title": "Environment",
            "type": "string",
            "enum": [
              "dev",
              "uat",
              "prod"
            ],
            "nullable": true
          }
        },
        "additionalProperties": false,
        "type": "object",
        "required": [
          "id",
          "source",
          "type",
          "data",
          "severity"
        ],
        "title": "CloudEvent",
        "description": "A CloudEvents 1.0 event in JSON structured mode, plus the hub's extension attributes."
      },
      "CostReport": {
        "properties": {
          "year": {
            "type": "integer",
            "title": "Year"
          },
          "month": {
            "type": "integer",
            "title": "Month"
          },
          "rows": {
            "items": {
              "$ref": "#/components/schemas/ResourceCostRow"
            },
            "type": "array",
            "title": "Rows"
          },
          "grand_total": {
            "type": "number",
            "title": "Grand Total"
          }
        },
        "type": "object",
        "required": [
          "year",
          "month",
          "rows",
          "grand_total"
        ],
        "title": "CostReport"
      },
      "CsvAbsenceImportRequest": {
        "properties": {
          "rows": {
            "items": {
              "$ref": "#/components/schemas/CsvAbsenceRow"
            },
            "type": "array",
            "title": "Rows"
          }
        },
        "type": "object",
        "required": [
          "rows"
        ],
        "title": "CsvAbsenceImportRequest"
      },
      "CsvAbsenceImportResult": {
        "properties": {
          "imported": {
            "type": "integer",
            "title": "Imported"
          },
          "skipped": {
            "type": "integer",
            "title": "Skipped"
          },
          "errors": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Errors"
          }
        },
        "type": "object",
        "required": [
          "imported",
          "skipped",
          "errors"
        ],
        "title": "CsvAbsenceImportResult"
      },
      "CsvAbsenceRow": {
        "properties": {
          "email": {
            "type": "string",
            "format": "email",
            "title": "Email"
          },
          "absence_date": {
            "type": "string",
            "format": "date",
            "title": "Absence Date"
          },
          "absence_type": {
            "type": "string",
            "title": "Absence Type",
            "default": "ferie"
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "email",
          "absence_date"
        ],
        "title": "CsvAbsenceRow"
      },
      "DeleteIn": {
        "properties": {
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "user"
        ],
        "title": "DeleteIn"
      },
      "DeployEventOut": {
        "properties": {
          "version": {
            "type": "string",
            "title": "Version"
          },
          "previous_version": {
            "title": "Previous Version",
            "type": "string",
            "nullable": true
          },
          "detected_at": {
            "type": "string",
            "format": "date-time",
            "title": "Detected At"
          },
          "previous_seen_at": {
            "title": "Previous Seen At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "is_baseline": {
            "type": "boolean",
            "title": "Is Baseline"
          },
          "direction": {
            "type": "string",
            "enum": [
              "upgrade",
              "rollback",
              "unknown",
              "baseline"
            ],
            "title": "Direction"
          },
          "runs": {
            "items": {
              "$ref": "#/components/schemas/RunRefOut"
            },
            "type": "array",
            "title": "Runs",
            "default": []
          },
          "changes": {
            "$ref": "#/components/schemas/ChangeSummaryOut",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "version",
          "previous_version",
          "detected_at",
          "previous_seen_at",
          "is_baseline",
          "direction"
        ],
        "title": "DeployEventOut"
      },
      "DocItemCreate": {
        "properties": {
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "url": {
            "type": "string",
            "title": "Url"
          },
          "type": {
            "type": "string",
            "enum": [
              "external",
              "embedded"
            ],
            "title": "Type",
            "default": "external"
          },
          "category": {
            "type": "string",
            "title": "Category",
            "default": "Generale"
          },
          "icon": {
            "type": "string",
            "enum": [
              "confluence",
              "page",
              "template",
              "web",
              "video"
            ],
            "title": "Icon",
            "default": "page"
          },
          "thumbnail_url": {
            "title": "Thumbnail Url",
            "type": "string",
            "nullable": true
          },
          "position": {
            "type": "integer",
            "title": "Position",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "title",
          "url"
        ],
        "title": "DocItemCreate"
      },
      "DocItemOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "url": {
            "type": "string",
            "title": "Url"
          },
          "type": {
            "type": "string",
            "title": "Type"
          },
          "category": {
            "type": "string",
            "title": "Category"
          },
          "icon": {
            "type": "string",
            "title": "Icon"
          },
          "thumbnail_url": {
            "title": "Thumbnail Url",
            "type": "string",
            "nullable": true
          },
          "position": {
            "type": "integer",
            "title": "Position"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "title",
          "description",
          "url",
          "type",
          "category",
          "icon",
          "thumbnail_url",
          "position",
          "created_at",
          "updated_at"
        ],
        "title": "DocItemOut"
      },
      "DocItemUpdate": {
        "properties": {
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "nullable": true
          },
          "type": {
            "title": "Type",
            "type": "string",
            "enum": [
              "external",
              "embedded"
            ],
            "nullable": true
          },
          "category": {
            "title": "Category",
            "type": "string",
            "nullable": true
          },
          "icon": {
            "title": "Icon",
            "type": "string",
            "enum": [
              "confluence",
              "page",
              "template",
              "web",
              "video"
            ],
            "nullable": true
          },
          "thumbnail_url": {
            "title": "Thumbnail Url",
            "type": "string",
            "nullable": true
          },
          "position": {
            "title": "Position",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "title": "DocItemUpdate"
      },
      "DqCatalogControlCreate": {
        "properties": {
          "category": {
            "type": "string",
            "title": "Category"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "type": "string",
            "title": "Description"
          },
          "dimension_id": {
            "type": "string",
            "format": "uuid",
            "title": "Dimension Id"
          },
          "created_by": {
            "title": "Created By",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "category",
          "name",
          "description",
          "dimension_id"
        ],
        "title": "DqCatalogControlCreate"
      },
      "DqCatalogControlOut": {
        "properties": {
          "category": {
            "type": "string",
            "title": "Category"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "type": "string",
            "title": "Description"
          },
          "dimension_id": {
            "type": "string",
            "format": "uuid",
            "title": "Dimension Id"
          },
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "dimension": {
            "$ref": "#/components/schemas/DqDimensionOut"
          },
          "created_by": {
            "title": "Created By",
            "type": "string",
            "nullable": true
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "category",
          "name",
          "description",
          "dimension_id",
          "id",
          "dimension",
          "created_by",
          "updated_by",
          "created_at",
          "updated_at"
        ],
        "title": "DqCatalogControlOut"
      },
      "DqCatalogControlUpdate": {
        "properties": {
          "category": {
            "title": "Category",
            "type": "string",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "dimension_id": {
            "title": "Dimension Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "DqCatalogControlUpdate"
      },
      "DqCategory": {
        "type": "string",
        "enum": [
          "puntuale",
          "intra_entita",
          "cross_entita"
        ],
        "title": "DqCategory"
      },
      "DqControlInstanceCreate": {
        "properties": {
          "domain_id": {
            "type": "string",
            "format": "uuid",
            "title": "Domain Id"
          },
          "catalog_control_id": {
            "type": "string",
            "format": "uuid",
            "title": "Catalog Control Id"
          },
          "table_ref": {
            "type": "string",
            "title": "Table Ref"
          },
          "field_ref": {
            "type": "string",
            "title": "Field Ref"
          },
          "owner": {
            "title": "Owner",
            "type": "string",
            "nullable": true
          },
          "risk": {
            "type": "string",
            "title": "Risk"
          },
          "impact": {
            "type": "string",
            "title": "Impact"
          },
          "status": {
            "type": "string",
            "title": "Status",
            "default": "da_implementare"
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "check_name": {
            "type": "string",
            "title": "Check Name"
          },
          "soda_url": {
            "title": "Soda Url",
            "type": "string",
            "nullable": true
          },
          "created_by": {
            "title": "Created By",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "domain_id",
          "catalog_control_id",
          "table_ref",
          "field_ref",
          "risk",
          "impact",
          "check_name"
        ],
        "title": "DqControlInstanceCreate"
      },
      "DqControlInstanceOut": {
        "properties": {
          "domain_id": {
            "type": "string",
            "format": "uuid",
            "title": "Domain Id"
          },
          "catalog_control_id": {
            "type": "string",
            "format": "uuid",
            "title": "Catalog Control Id"
          },
          "table_ref": {
            "type": "string",
            "title": "Table Ref"
          },
          "field_ref": {
            "type": "string",
            "title": "Field Ref"
          },
          "owner": {
            "title": "Owner",
            "type": "string",
            "nullable": true
          },
          "risk": {
            "type": "string",
            "title": "Risk"
          },
          "impact": {
            "type": "string",
            "title": "Impact"
          },
          "status": {
            "type": "string",
            "title": "Status",
            "default": "da_implementare"
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "check_name": {
            "title": "Check Name",
            "type": "string",
            "nullable": true
          },
          "soda_url": {
            "title": "Soda Url",
            "type": "string",
            "nullable": true
          },
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "catalog_control": {
            "$ref": "#/components/schemas/DqCatalogControlOut"
          },
          "created_by": {
            "title": "Created By",
            "type": "string",
            "nullable": true
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "domain_id",
          "catalog_control_id",
          "table_ref",
          "field_ref",
          "risk",
          "impact",
          "check_name",
          "soda_url",
          "id",
          "catalog_control",
          "created_by",
          "updated_by",
          "created_at",
          "updated_at"
        ],
        "title": "DqControlInstanceOut"
      },
      "DqControlInstanceUpdate": {
        "properties": {
          "table_ref": {
            "title": "Table Ref",
            "type": "string",
            "nullable": true
          },
          "field_ref": {
            "title": "Field Ref",
            "type": "string",
            "nullable": true
          },
          "owner": {
            "title": "Owner",
            "type": "string",
            "nullable": true
          },
          "risk": {
            "title": "Risk",
            "type": "string",
            "nullable": true
          },
          "impact": {
            "title": "Impact",
            "type": "string",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "check_name": {
            "title": "Check Name",
            "type": "string",
            "nullable": true
          },
          "soda_url": {
            "title": "Soda Url",
            "type": "string",
            "nullable": true
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "DqControlInstanceUpdate"
      },
      "DqControlStatus": {
        "type": "string",
        "enum": [
          "da_implementare",
          "in_sviluppo",
          "attivo",
          "non_attivo",
          "eliminato"
        ],
        "title": "DqControlStatus"
      },
      "DqDimensionCreate": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "sort_order": {
            "type": "integer",
            "title": "Sort Order",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "name"
        ],
        "title": "DqDimensionCreate"
      },
      "DqDimensionOut": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "sort_order": {
            "type": "integer",
            "title": "Sort Order",
            "default": 0
          },
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          }
        },
        "type": "object",
        "required": [
          "name",
          "id"
        ],
        "title": "DqDimensionOut"
      },
      "DqDimensionUpdate": {
        "properties": {
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "sort_order": {
            "title": "Sort Order",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "title": "DqDimensionUpdate"
      },
      "DqDomainCreate": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "sort_order": {
            "type": "integer",
            "title": "Sort Order",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "name"
        ],
        "title": "DqDomainCreate"
      },
      "DqDomainOut": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "sort_order": {
            "type": "integer",
            "title": "Sort Order",
            "default": 0
          },
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "name",
          "id",
          "created_at",
          "updated_at"
        ],
        "title": "DqDomainOut"
      },
      "DqDomainUpdate": {
        "properties": {
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "sort_order": {
            "title": "Sort Order",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "title": "DqDomainUpdate"
      },
      "Drift": {
        "type": "string",
        "enum": [
          "EQUAL",
          "BEHIND",
          "AHEAD",
          "UNKNOWN"
        ],
        "title": "Drift"
      },
      "EaAssistantOut": {
        "properties": {
          "answer": {
            "type": "string",
            "title": "Answer"
          },
          "highlight": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Highlight"
          },
          "labels": {
            "additionalProperties": {
              "type": "string"
            },
            "type": "object",
            "title": "Labels"
          },
          "steps": {
            "items": {
              "additionalProperties": {
                "type": "string"
              },
              "type": "object"
            },
            "type": "array",
            "title": "Steps"
          },
          "provider": {
            "type": "string",
            "title": "Provider"
          },
          "model": {
            "type": "string",
            "title": "Model"
          },
          "fallback_used": {
            "type": "boolean",
            "title": "Fallback Used"
          }
        },
        "type": "object",
        "required": [
          "answer",
          "highlight",
          "labels",
          "steps",
          "provider",
          "model",
          "fallback_used"
        ],
        "title": "EaAssistantOut"
      },
      "EaAssistantRequest": {
        "properties": {
          "messages": {
            "items": {
              "$ref": "#/components/schemas/EaChatMessage"
            },
            "type": "array",
            "maxItems": 40,
            "minItems": 1,
            "title": "Messages"
          },
          "context": {
            "title": "Context",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "messages"
        ],
        "title": "EaAssistantRequest"
      },
      "EaChangeBulk": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "ids": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "maxItems": 200,
            "minItems": 1,
            "title": "Ids"
          },
          "decision": {
            "type": "string",
            "pattern": "^(approve|reject)$",
            "title": "Decision"
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "ids",
          "decision"
        ],
        "title": "EaChangeBulk"
      },
      "EaChangeDecision": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          },
          "parent_id": {
            "title": "Parent Id",
            "type": "string",
            "nullable": true
          },
          "ctype": {
            "title": "Ctype",
            "type": "string",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaChangeDecision"
      },
      "EaChangeOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "run_id": {
            "title": "Run Id",
            "type": "string",
            "nullable": true
          },
          "entity": {
            "type": "string",
            "title": "Entity"
          },
          "op": {
            "type": "string",
            "title": "Op"
          },
          "target_id": {
            "type": "string",
            "title": "Target Id"
          },
          "before": {
            "title": "Before",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "after": {
            "title": "After",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "structural": {
            "type": "boolean",
            "title": "Structural"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "reviewed_by": {
            "title": "Reviewed By",
            "type": "string",
            "nullable": true
          },
          "reviewed_at": {
            "title": "Reviewed At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "review_note": {
            "title": "Review Note",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "run_id",
          "entity",
          "op",
          "target_id",
          "before",
          "after",
          "structural",
          "status",
          "reviewed_by",
          "reviewed_at",
          "review_note",
          "created_at"
        ],
        "title": "EaChangeOut"
      },
      "EaChatMessage": {
        "properties": {
          "role": {
            "type": "string",
            "pattern": "^(user|assistant)$",
            "title": "Role"
          },
          "content": {
            "type": "string",
            "maxLength": 4000,
            "minLength": 1,
            "title": "Content"
          }
        },
        "type": "object",
        "required": [
          "role",
          "content"
        ],
        "title": "EaChatMessage"
      },
      "EaComponentOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          }
        },
        "type": "object",
        "required": [
          "id",
          "name"
        ],
        "title": "EaComponentOut"
      },
      "EaEdgeCreate": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "from_id": {
            "type": "string",
            "title": "From Id"
          },
          "to_id": {
            "type": "string",
            "title": "To Id"
          },
          "type": {
            "type": "string",
            "title": "Type"
          },
          "label": {
            "title": "Label",
            "type": "string",
            "nullable": true
          },
          "note": {
            "type": "string",
            "title": "Note"
          }
        },
        "type": "object",
        "required": [
          "from_id",
          "to_id",
          "type",
          "note"
        ],
        "title": "EaEdgeCreate"
      },
      "EaEdgeNote": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaEdgeNote"
      },
      "EaEdgeOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "from": {
            "type": "string",
            "title": "From"
          },
          "to": {
            "type": "string",
            "title": "To"
          },
          "type": {
            "type": "string",
            "title": "Type"
          },
          "label": {
            "title": "Label",
            "type": "string",
            "nullable": true
          },
          "origin": {
            "type": "string",
            "title": "Origin"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "confidence": {
            "type": "integer",
            "title": "Confidence"
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          },
          "created_by": {
            "title": "Created By",
            "type": "string",
            "nullable": true
          },
          "verified_by": {
            "title": "Verified By",
            "type": "string",
            "nullable": true
          },
          "verified_at": {
            "title": "Verified At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "from",
          "to",
          "type",
          "label",
          "origin",
          "status",
          "confidence",
          "note",
          "created_by",
          "verified_by",
          "verified_at"
        ],
        "title": "EaEdgeOut"
      },
      "EaEdgeUpdate": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "type": {
            "title": "Type",
            "type": "string",
            "nullable": true
          },
          "label": {
            "title": "Label",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaEdgeUpdate"
      },
      "EaFlowOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "subtitle": {
            "type": "string",
            "title": "Subtitle"
          },
          "process": {
            "type": "string",
            "title": "Process"
          },
          "process_name": {
            "type": "string",
            "title": "Process Name"
          },
          "services": {
            "items": {
              "additionalProperties": {
                "type": "string"
              },
              "type": "object"
            },
            "type": "array",
            "title": "Services"
          },
          "lanes": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Lanes"
          },
          "steps": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Steps"
          },
          "missing": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Missing"
          },
          "validated": {
            "type": "boolean",
            "title": "Validated"
          },
          "sanp_url": {
            "title": "Sanp Url",
            "type": "string",
            "nullable": true
          },
          "source": {
            "type": "string",
            "title": "Source"
          }
        },
        "type": "object",
        "required": [
          "id",
          "name",
          "subtitle",
          "process",
          "process_name",
          "services",
          "lanes",
          "steps",
          "missing",
          "validated",
          "source"
        ],
        "title": "EaFlowOut",
        "description": "A curated payment flow, step by step, tied to the map nodes (draft until validated)."
      },
      "EaHistoryItem": {
        "properties": {
          "action": {
            "type": "string",
            "title": "Action"
          },
          "resource_type": {
            "title": "Resource Type",
            "type": "string",
            "nullable": true
          },
          "resource_id": {
            "title": "Resource Id",
            "type": "string",
            "nullable": true
          },
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "at": {
            "type": "string",
            "format": "date-time",
            "title": "At"
          },
          "detail": {
            "additionalProperties": true,
            "type": "object",
            "title": "Detail"
          }
        },
        "type": "object",
        "required": [
          "action",
          "resource_type",
          "resource_id",
          "actor",
          "at",
          "detail"
        ],
        "title": "EaHistoryItem"
      },
      "EaImpactItem": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "depth": {
            "type": "integer",
            "title": "Depth"
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "name",
          "depth"
        ],
        "title": "EaImpactItem"
      },
      "EaImpactResponse": {
        "properties": {
          "node_id": {
            "type": "string",
            "title": "Node Id"
          },
          "depth": {
            "type": "integer",
            "title": "Depth"
          },
          "upstream": {
            "items": {
              "$ref": "#/components/schemas/EaImpactItem"
            },
            "type": "array",
            "title": "Upstream"
          },
          "downstream": {
            "items": {
              "$ref": "#/components/schemas/EaImpactItem"
            },
            "type": "array",
            "title": "Downstream"
          }
        },
        "type": "object",
        "required": [
          "node_id",
          "depth",
          "upstream",
          "downstream"
        ],
        "title": "EaImpactResponse"
      },
      "EaImpactRulesOut": {
        "properties": {
          "categories": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Categories"
          },
          "change_risk": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Change Risk"
          },
          "promotion": {
            "additionalProperties": true,
            "type": "object",
            "title": "Promotion"
          },
          "depth": {
            "type": "integer",
            "title": "Depth"
          }
        },
        "type": "object",
        "required": [
          "categories",
          "change_risk",
          "promotion",
          "depth"
        ],
        "title": "EaImpactRulesOut",
        "description": "How the risk of a release is rated, straight from the rules the analysis applies."
      },
      "EaInfraActionGroupOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "channels": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Channels"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "channels"
        ],
        "title": "EaInfraActionGroupOut"
      },
      "EaInfraAlertOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "severity": {
            "anyOf": [
              {
                "type": "integer"
              },
              {
                "type": "string"
              },
              {
                "type": "null"
              }
            ],
            "title": "Severity"
          },
          "kind": {
            "title": "Kind",
            "type": "string",
            "nullable": true
          },
          "targets": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Targets"
          },
          "action_groups": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Action Groups"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "severity",
          "kind",
          "targets",
          "action_groups"
        ],
        "title": "EaInfraAlertOut"
      },
      "EaInfraDashboardOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label"
        ],
        "title": "EaInfraDashboardOut"
      },
      "EaInfraLinkOut": {
        "properties": {
          "from": {
            "type": "string",
            "title": "From"
          },
          "to": {
            "type": "string",
            "title": "To"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "origin": {
            "type": "string",
            "title": "Origin"
          },
          "evidence": {
            "additionalProperties": true,
            "type": "object",
            "title": "Evidence"
          }
        },
        "type": "object",
        "required": [
          "from",
          "to",
          "kind",
          "origin",
          "evidence"
        ],
        "title": "EaInfraLinkOut"
      },
      "EaInfraLinkSide": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "ltype": {
            "type": "string",
            "title": "Ltype"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "origin": {
            "type": "string",
            "title": "Origin"
          },
          "envs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Envs"
          },
          "evidence": {
            "additionalProperties": true,
            "type": "object",
            "title": "Evidence"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "ltype",
          "kind",
          "origin",
          "envs",
          "evidence"
        ],
        "title": "EaInfraLinkSide"
      },
      "EaInfraMonitoringOut": {
        "properties": {
          "alerts": {
            "items": {
              "$ref": "#/components/schemas/EaInfraAlertOut"
            },
            "type": "array",
            "title": "Alerts"
          },
          "action_groups": {
            "items": {
              "$ref": "#/components/schemas/EaInfraActionGroupOut"
            },
            "type": "array",
            "title": "Action Groups"
          },
          "dashboards": {
            "items": {
              "$ref": "#/components/schemas/EaInfraDashboardOut"
            },
            "type": "array",
            "title": "Dashboards"
          }
        },
        "type": "object",
        "required": [
          "alerts",
          "action_groups",
          "dashboards"
        ],
        "title": "EaInfraMonitoringOut"
      },
      "EaInfraResourceDetail": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "ltype": {
            "type": "string",
            "title": "Ltype"
          },
          "vendor": {
            "type": "string",
            "title": "Vendor"
          },
          "tf_type": {
            "type": "string",
            "title": "Tf Type"
          },
          "address": {
            "type": "string",
            "title": "Address"
          },
          "repo": {
            "type": "string",
            "title": "Repo"
          },
          "stack": {
            "type": "string",
            "title": "Stack"
          },
          "file_url": {
            "title": "File Url",
            "type": "string",
            "nullable": true
          },
          "parent": {
            "title": "Parent",
            "type": "string",
            "nullable": true
          },
          "blueprint": {
            "title": "Blueprint",
            "type": "string",
            "nullable": true
          },
          "node": {
            "title": "Node",
            "type": "string",
            "nullable": true
          },
          "external": {
            "type": "boolean",
            "title": "External"
          },
          "envs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Envs"
          },
          "location": {
            "title": "Location",
            "type": "string",
            "nullable": true
          },
          "attrs": {
            "additionalProperties": true,
            "type": "object",
            "title": "Attrs"
          },
          "names": {
            "additionalProperties": {
              "type": "string"
            },
            "type": "object",
            "title": "Names"
          },
          "locations": {
            "additionalProperties": {
              "type": "string"
            },
            "type": "object",
            "title": "Locations"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "node_name": {
            "title": "Node Name",
            "type": "string",
            "nullable": true
          },
          "children": {
            "type": "integer",
            "title": "Children"
          },
          "out": {
            "items": {
              "$ref": "#/components/schemas/EaInfraLinkSide"
            },
            "type": "array",
            "title": "Out"
          },
          "in": {
            "items": {
              "$ref": "#/components/schemas/EaInfraLinkSide"
            },
            "type": "array",
            "title": "In"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "ltype",
          "vendor",
          "tf_type",
          "address",
          "repo",
          "stack",
          "file_url",
          "parent",
          "blueprint",
          "node",
          "external",
          "envs",
          "location",
          "attrs",
          "names",
          "locations",
          "status",
          "node_name",
          "children",
          "out",
          "in"
        ],
        "title": "EaInfraResourceDetail"
      },
      "EaInfraResourceOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "ltype": {
            "type": "string",
            "title": "Ltype"
          },
          "vendor": {
            "type": "string",
            "title": "Vendor"
          },
          "tf_type": {
            "type": "string",
            "title": "Tf Type"
          },
          "address": {
            "type": "string",
            "title": "Address"
          },
          "repo": {
            "type": "string",
            "title": "Repo"
          },
          "stack": {
            "type": "string",
            "title": "Stack"
          },
          "file_url": {
            "title": "File Url",
            "type": "string",
            "nullable": true
          },
          "parent": {
            "title": "Parent",
            "type": "string",
            "nullable": true
          },
          "blueprint": {
            "title": "Blueprint",
            "type": "string",
            "nullable": true
          },
          "node": {
            "title": "Node",
            "type": "string",
            "nullable": true
          },
          "external": {
            "type": "boolean",
            "title": "External"
          },
          "envs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Envs"
          },
          "location": {
            "title": "Location",
            "type": "string",
            "nullable": true
          },
          "attrs": {
            "additionalProperties": true,
            "type": "object",
            "title": "Attrs"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "ltype",
          "vendor",
          "tf_type",
          "address",
          "repo",
          "stack",
          "file_url",
          "parent",
          "blueprint",
          "node",
          "external",
          "envs",
          "location",
          "attrs"
        ],
        "title": "EaInfraResourceOut"
      },
      "EaInfraViewOut": {
        "properties": {
          "env": {
            "type": "string",
            "title": "Env"
          },
          "envs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Envs"
          },
          "synced_at": {
            "title": "Synced At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "resources": {
            "items": {
              "$ref": "#/components/schemas/EaInfraResourceOut"
            },
            "type": "array",
            "title": "Resources"
          },
          "links": {
            "items": {
              "$ref": "#/components/schemas/EaInfraLinkOut"
            },
            "type": "array",
            "title": "Links"
          },
          "monitoring": {
            "$ref": "#/components/schemas/EaInfraMonitoringOut"
          }
        },
        "type": "object",
        "required": [
          "env",
          "envs",
          "synced_at",
          "resources",
          "links",
          "monitoring"
        ],
        "title": "EaInfraViewOut"
      },
      "EaKbResponse": {
        "properties": {
          "meta": {
            "additionalProperties": true,
            "type": "object",
            "title": "Meta"
          },
          "nodes": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Nodes"
          },
          "edges": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Edges"
          },
          "blueprint": {
            "additionalProperties": true,
            "type": "object",
            "title": "Blueprint"
          }
        },
        "type": "object",
        "required": [
          "meta",
          "nodes",
          "edges",
          "blueprint"
        ],
        "title": "EaKbResponse",
        "description": "Knowledge base in the shape used by the map views (kept loose on purpose)."
      },
      "EaLiveOut": {
        "properties": {
          "env": {
            "type": "string",
            "title": "Env"
          },
          "days": {
            "type": "integer",
            "title": "Days"
          },
          "generated_at": {
            "type": "string",
            "title": "Generated At"
          },
          "objects": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Objects"
          },
          "nodes": {
            "additionalProperties": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "object",
            "title": "Nodes"
          },
          "unmapped": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Unmapped"
          },
          "feed": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Feed"
          },
          "counts": {
            "additionalProperties": {
              "type": "integer"
            },
            "type": "object",
            "title": "Counts"
          }
        },
        "type": "object",
        "required": [
          "env",
          "days",
          "generated_at",
          "objects",
          "nodes",
          "unmapped",
          "feed",
          "counts"
        ],
        "title": "EaLiveOut",
        "description": "Recent outcomes of the automated test runs, tied to the map nodes."
      },
      "EaNodeCreate": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "id": {
            "type": "string",
            "title": "Id"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "parent_id": {
            "title": "Parent Id",
            "type": "string",
            "nullable": true
          },
          "repo": {
            "title": "Repo",
            "type": "string",
            "nullable": true
          },
          "ctype": {
            "title": "Ctype",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "name"
        ],
        "title": "EaNodeCreate"
      },
      "EaNodeDetail": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "parent": {
            "title": "Parent",
            "type": "string",
            "nullable": true
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "desc": {
            "title": "Desc",
            "type": "string",
            "nullable": true
          },
          "attrs": {
            "additionalProperties": true,
            "type": "object",
            "title": "Attrs"
          },
          "source": {
            "type": "string",
            "title": "Source"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "verified_at": {
            "title": "Verified At",
            "nullable": true
          },
          "verified_by": {
            "title": "Verified By",
            "type": "string",
            "nullable": true
          },
          "qa": {
            "title": "Qa",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "docs": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Docs"
          },
          "out": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Out"
          },
          "in": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "In"
          },
          "dq": {
            "title": "Dq",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "infra": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Infra",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "parent",
          "name",
          "desc",
          "attrs",
          "source",
          "status",
          "verified_at",
          "qa",
          "docs",
          "out",
          "in"
        ],
        "title": "EaNodeDetail"
      },
      "EaNodeOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "parent_id": {
            "title": "Parent Id",
            "type": "string",
            "nullable": true
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "source": {
            "type": "string",
            "title": "Source"
          },
          "verified_by": {
            "title": "Verified By",
            "type": "string",
            "nullable": true
          },
          "verified_at": {
            "title": "Verified At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "parent_id",
          "name",
          "description",
          "source",
          "verified_by",
          "verified_at"
        ],
        "title": "EaNodeOut"
      },
      "EaNodeUpdate": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "parent_id": {
            "title": "Parent Id",
            "type": "string",
            "nullable": true
          },
          "ctype": {
            "title": "Ctype",
            "type": "string",
            "nullable": true
          },
          "layer": {
            "title": "Layer",
            "type": "string",
            "nullable": true
          },
          "doc_url": {
            "title": "Doc Url",
            "type": "string",
            "nullable": true
          },
          "slack_url": {
            "title": "Slack Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaNodeUpdate"
      },
      "EaQaOut": {
        "properties": {
          "node_id": {
            "type": "string",
            "title": "Node Id"
          },
          "under_qa": {
            "title": "Under Qa",
            "type": "boolean",
            "nullable": true
          },
          "tas_ci_override": {
            "title": "Tas Ci Override",
            "type": "boolean",
            "nullable": true
          },
          "qa_owner": {
            "title": "Qa Owner",
            "type": "string",
            "nullable": true
          },
          "qa_notes": {
            "title": "Qa Notes",
            "type": "string",
            "nullable": true
          },
          "manual_updated_by": {
            "title": "Manual Updated By",
            "type": "string",
            "nullable": true
          },
          "manual_updated_at": {
            "title": "Manual Updated At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "node_id",
          "under_qa",
          "tas_ci_override",
          "qa_owner",
          "qa_notes",
          "manual_updated_by",
          "manual_updated_at"
        ],
        "title": "EaQaOut"
      },
      "EaQaUpdate": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "under_qa": {
            "title": "Under Qa",
            "type": "boolean",
            "nullable": true
          },
          "tas_ci_override": {
            "title": "Tas Ci Override",
            "type": "boolean",
            "nullable": true
          },
          "qa_owner": {
            "title": "Qa Owner",
            "type": "string",
            "nullable": true
          },
          "qa_notes": {
            "title": "Qa Notes",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaQaUpdate"
      },
      "EaReleaseImpactOut": {
        "properties": {
          "change": {
            "additionalProperties": true,
            "type": "object",
            "title": "Change"
          },
          "component": {
            "additionalProperties": true,
            "type": "object",
            "title": "Component"
          },
          "risk": {
            "type": "string",
            "title": "Risk"
          },
          "risk_explain": {
            "additionalProperties": true,
            "type": "object",
            "title": "Risk Explain"
          },
          "categories": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Categories"
          },
          "impacted": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Impacted"
          },
          "suites": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Suites"
          },
          "gaps": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Gaps"
          },
          "processes": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Processes"
          },
          "highlight": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Highlight"
          }
        },
        "type": "object",
        "required": [
          "change",
          "component",
          "risk",
          "risk_explain",
          "categories",
          "impacted",
          "suites",
          "gaps",
          "processes",
          "highlight"
        ],
        "title": "EaReleaseImpactOut"
      },
      "EaReleaseImpactRequest": {
        "properties": {
          "url": {
            "title": "Url",
            "type": "string",
            "maxLength": 500,
            "nullable": true
          },
          "repo": {
            "title": "Repo",
            "type": "string",
            "maxLength": 200,
            "nullable": true
          },
          "base": {
            "title": "Base",
            "type": "string",
            "maxLength": 200,
            "nullable": true
          },
          "head": {
            "title": "Head",
            "type": "string",
            "maxLength": 200,
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaReleaseImpactRequest",
        "description": "A GitHub pull request or comparison link, or repository + base + head."
      },
      "EaSyncRequest": {
        "properties": {
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "EaSyncRequest"
      },
      "EaSyncRunOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "trigger": {
            "type": "string",
            "title": "Trigger"
          },
          "triggered_by": {
            "title": "Triggered By",
            "type": "string",
            "nullable": true
          },
          "started_at": {
            "type": "string",
            "format": "date-time",
            "title": "Started At"
          },
          "finished_at": {
            "title": "Finished At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "stats": {
            "additionalProperties": true,
            "type": "object",
            "title": "Stats"
          },
          "error": {
            "title": "Error",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "trigger",
          "triggered_by",
          "started_at",
          "finished_at",
          "status",
          "stats",
          "error"
        ],
        "title": "EaSyncRunOut"
      },
      "EaSyncStatusOut": {
        "properties": {
          "running": {
            "$ref": "#/components/schemas/EaSyncRunOut",
            "nullable": true
          },
          "last": {
            "$ref": "#/components/schemas/EaSyncRunOut",
            "nullable": true
          },
          "last_success_at": {
            "title": "Last Success At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_error": {
            "title": "Last Error",
            "type": "string",
            "nullable": true
          },
          "open_changes": {
            "type": "integer",
            "title": "Open Changes"
          }
        },
        "type": "object",
        "required": [
          "running",
          "last",
          "last_success_at",
          "last_error",
          "open_changes"
        ],
        "title": "EaSyncStatusOut"
      },
      "EnvEnum": {
        "type": "string",
        "enum": [
          "DEV",
          "UAT",
          "PROD"
        ],
        "title": "EnvEnum"
      },
      "EstimateDriftGroup": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "original_estimate_sec": {
            "type": "integer",
            "title": "Original Estimate Sec"
          },
          "time_spent_sec": {
            "type": "integer",
            "title": "Time Spent Sec"
          }
        },
        "type": "object",
        "required": [
          "name",
          "original_estimate_sec",
          "time_spent_sec"
        ],
        "title": "EstimateDriftGroup"
      },
      "EstimateDriftItem": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "summary": {
            "type": "string",
            "title": "Summary"
          },
          "issue_type": {
            "type": "string",
            "title": "Issue Type"
          },
          "assignee": {
            "type": "string",
            "title": "Assignee"
          },
          "original_estimate_sec": {
            "type": "integer",
            "title": "Original Estimate Sec"
          },
          "time_spent_sec": {
            "type": "integer",
            "title": "Time Spent Sec"
          },
          "drift_sec": {
            "type": "integer",
            "title": "Drift Sec"
          },
          "drift_pct": {
            "type": "number",
            "title": "Drift Pct"
          }
        },
        "type": "object",
        "required": [
          "key",
          "summary",
          "issue_type",
          "assignee",
          "original_estimate_sec",
          "time_spent_sec",
          "drift_sec",
          "drift_pct"
        ],
        "title": "EstimateDriftItem"
      },
      "EventIngestOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "status": {
            "type": "string",
            "enum": [
              "accepted",
              "duplicate",
              "suppressed"
            ],
            "title": "Status"
          }
        },
        "type": "object",
        "required": [
          "id",
          "status"
        ],
        "title": "EventIngestOut"
      },
      "ExternalResourceCreate": {
        "properties": {
          "first_name": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "First Name"
          },
          "last_name": {
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "title": "Last Name"
          },
          "email": {
            "type": "string",
            "format": "email",
            "title": "Email"
          },
          "company": {
            "type": "string",
            "maxLength": 200,
            "minLength": 1,
            "title": "Company"
          },
          "role": {
            "type": "string",
            "maxLength": 200,
            "minLength": 1,
            "title": "Role"
          },
          "daily_rate": {
            "type": "number",
            "exclusiveMinimum": true,
            "title": "Daily Rate",
            "minimum": 0.0
          },
          "contract_start": {
            "type": "string",
            "format": "date",
            "title": "Contract Start"
          },
          "contract_end": {
            "title": "Contract End",
            "type": "string",
            "format": "date",
            "nullable": true
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "first_name",
          "last_name",
          "email",
          "company",
          "role",
          "daily_rate",
          "contract_start"
        ],
        "title": "ExternalResourceCreate"
      },
      "ExternalResourceOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "first_name": {
            "type": "string",
            "title": "First Name"
          },
          "last_name": {
            "type": "string",
            "title": "Last Name"
          },
          "email": {
            "type": "string",
            "title": "Email"
          },
          "company": {
            "type": "string",
            "title": "Company"
          },
          "role": {
            "type": "string",
            "title": "Role"
          },
          "daily_rate": {
            "type": "number",
            "title": "Daily Rate"
          },
          "contract_start": {
            "type": "string",
            "format": "date",
            "title": "Contract Start"
          },
          "contract_end": {
            "title": "Contract End",
            "type": "string",
            "format": "date",
            "nullable": true
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "is_active": {
            "type": "boolean",
            "title": "Is Active"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "first_name",
          "last_name",
          "email",
          "company",
          "role",
          "daily_rate",
          "contract_start",
          "contract_end",
          "notes",
          "is_active",
          "created_at",
          "updated_at"
        ],
        "title": "ExternalResourceOut"
      },
      "ExternalResourceUpdate": {
        "properties": {
          "first_name": {
            "title": "First Name",
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "nullable": true
          },
          "last_name": {
            "title": "Last Name",
            "type": "string",
            "maxLength": 100,
            "minLength": 1,
            "nullable": true
          },
          "email": {
            "title": "Email",
            "type": "string",
            "format": "email",
            "nullable": true
          },
          "company": {
            "title": "Company",
            "type": "string",
            "maxLength": 200,
            "minLength": 1,
            "nullable": true
          },
          "role": {
            "title": "Role",
            "type": "string",
            "maxLength": 200,
            "minLength": 1,
            "nullable": true
          },
          "daily_rate": {
            "title": "Daily Rate",
            "type": "number",
            "exclusiveMinimum": true,
            "minimum": 0.0,
            "nullable": true
          },
          "contract_start": {
            "title": "Contract Start",
            "type": "string",
            "format": "date",
            "nullable": true
          },
          "contract_end": {
            "title": "Contract End",
            "type": "string",
            "format": "date",
            "nullable": true
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "is_active": {
            "title": "Is Active",
            "type": "boolean",
            "nullable": true
          }
        },
        "type": "object",
        "title": "ExternalResourceUpdate"
      },
      "FeatureVisibilityItem": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "route": {
            "type": "string",
            "title": "Route"
          },
          "action": {
            "type": "string",
            "title": "Action"
          },
          "external": {
            "type": "boolean",
            "title": "External"
          },
          "enabled": {
            "type": "boolean",
            "title": "Enabled"
          }
        },
        "type": "object",
        "required": [
          "key",
          "label",
          "route",
          "action",
          "external",
          "enabled"
        ],
        "title": "FeatureVisibilityItem"
      },
      "FeatureVisibilityResponse": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/FeatureVisibilityItem"
            },
            "type": "array",
            "title": "Items"
          }
        },
        "type": "object",
        "required": [
          "items"
        ],
        "title": "FeatureVisibilityResponse"
      },
      "FeatureVisibilityUpdate": {
        "properties": {
          "enabled": {
            "type": "boolean",
            "title": "Enabled"
          }
        },
        "type": "object",
        "required": [
          "enabled"
        ],
        "title": "FeatureVisibilityUpdate"
      },
      "FeatureVisibilityUpdateResponse": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "enabled": {
            "type": "boolean",
            "title": "Enabled"
          }
        },
        "type": "object",
        "required": [
          "key",
          "enabled"
        ],
        "title": "FeatureVisibilityUpdateResponse"
      },
      "FlakyFlagIn": {
        "properties": {
          "test_object": {
            "type": "string",
            "minLength": 1,
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "minLength": 1,
            "title": "Test Type"
          },
          "scenario_name": {
            "type": "string",
            "minLength": 1,
            "title": "Scenario Name"
          },
          "is_flaky": {
            "type": "boolean",
            "title": "Is Flaky"
          },
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "test_object",
          "test_type",
          "scenario_name",
          "is_flaky",
          "user"
        ],
        "title": "FlakyFlagIn"
      },
      "FlakyFlagOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "title": "Test Type"
          },
          "scenario_name": {
            "type": "string",
            "title": "Scenario Name"
          },
          "is_flaky": {
            "type": "boolean",
            "title": "Is Flaky"
          },
          "flagged_by": {
            "title": "Flagged By",
            "type": "string",
            "nullable": true
          },
          "flagged_at": {
            "title": "Flagged At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object",
          "test_type",
          "scenario_name",
          "is_flaky",
          "flagged_by",
          "flagged_at",
          "updated_by",
          "updated_at"
        ],
        "title": "FlakyFlagOut"
      },
      "FlakyHistoryItemOut": {
        "properties": {
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "ts": {
            "type": "string",
            "format": "date-time",
            "title": "Ts"
          },
          "outcome": {
            "type": "string",
            "enum": [
              "P",
              "R",
              "F"
            ],
            "title": "Outcome"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "retries": {
            "title": "Retries",
            "type": "integer",
            "nullable": true
          },
          "error_message": {
            "title": "Error Message",
            "type": "string",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "test_version": {
            "title": "Test Version",
            "type": "string",
            "nullable": true
          },
          "test_object_version": {
            "type": "string",
            "title": "Test Object Version"
          },
          "test_origin": {
            "title": "Test Origin",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "run_id",
          "ts",
          "outcome",
          "status",
          "retries",
          "error_message",
          "allure_url",
          "test_version",
          "test_object_version",
          "test_origin"
        ],
        "title": "FlakyHistoryItemOut"
      },
      "FlakyRecomputeIn": {
        "properties": {
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "user"
        ],
        "title": "FlakyRecomputeIn"
      },
      "FlakyRecomputeStatusOut": {
        "properties": {
          "last_attempt_at": {
            "type": "string",
            "format": "date-time",
            "title": "Last Attempt At"
          },
          "last_success_at": {
            "title": "Last Success At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_error": {
            "title": "Last Error",
            "type": "string",
            "nullable": true
          },
          "last_trigger": {
            "title": "Last Trigger",
            "type": "string",
            "nullable": true
          },
          "last_requested_by": {
            "title": "Last Requested By",
            "type": "string",
            "nullable": true
          },
          "scored_count": {
            "type": "integer",
            "title": "Scored Count"
          }
        },
        "type": "object",
        "required": [
          "last_attempt_at",
          "last_success_at",
          "last_error",
          "last_trigger",
          "last_requested_by",
          "scored_count"
        ],
        "title": "FlakyRecomputeStatusOut"
      },
      "FlakyScenarioIn": {
        "properties": {
          "id": {
            "title": "Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "suite_id": {
            "title": "Suite Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "nullable": true
          },
          "scenario_name": {
            "type": "string",
            "title": "Scenario Name"
          },
          "test_object_version": {
            "title": "Test Object Version",
            "type": "string",
            "nullable": true
          },
          "test_version": {
            "title": "Test Version",
            "type": "string",
            "nullable": true
          },
          "inserted_at": {
            "title": "Inserted At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "is_flaky": {
            "type": "boolean",
            "title": "Is Flaky",
            "default": true
          },
          "user": {
            "title": "User",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "test_object",
          "scenario_name"
        ],
        "title": "FlakyScenarioIn",
        "description": "Flag sent by the NRT/TAS/QG report panels.\n\nFlags belong to the scenario (test_object + test_type + scenario_name): version fields are\naccepted for compatibility, and test_type is resolved from suite_id when missing."
      },
      "FlakyScenarioOut": {
        "properties": {
          "id": {
            "title": "Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "suite_id": {
            "title": "Suite Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "title": "Test Type"
          },
          "scenario_name": {
            "type": "string",
            "title": "Scenario Name"
          },
          "test_object_version": {
            "title": "Test Object Version",
            "type": "string",
            "nullable": true
          },
          "test_version": {
            "title": "Test Version",
            "type": "string",
            "nullable": true
          },
          "inserted_at": {
            "title": "Inserted At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "is_flaky": {
            "type": "boolean",
            "title": "Is Flaky"
          }
        },
        "type": "object",
        "required": [
          "test_object",
          "test_type",
          "scenario_name",
          "is_flaky"
        ],
        "title": "FlakyScenarioOut"
      },
      "FlakyScenarioRowOut": {
        "properties": {
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "title": "Test Type"
          },
          "scenario_name": {
            "type": "string",
            "title": "Scenario Name"
          },
          "env": {
            "type": "string",
            "title": "Env"
          },
          "score": {
            "title": "Score",
            "type": "integer",
            "nullable": true
          },
          "level": {
            "title": "Level",
            "type": "integer",
            "nullable": true
          },
          "state": {
            "type": "string",
            "enum": [
              "OK",
              "INSUFFICIENT_DATA",
              "BROKEN"
            ],
            "title": "State"
          },
          "flip_rate": {
            "title": "Flip Rate",
            "type": "number",
            "nullable": true
          },
          "retry_pass_rate": {
            "title": "Retry Pass Rate",
            "type": "number",
            "nullable": true
          },
          "runs_analyzed": {
            "type": "integer",
            "title": "Runs Analyzed"
          },
          "last_failure_at": {
            "title": "Last Failure At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "recent_outcomes": {
            "items": {
              "$ref": "#/components/schemas/OutcomePointOut"
            },
            "type": "array",
            "title": "Recent Outcomes"
          },
          "last_suite_id": {
            "title": "Last Suite Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "is_flaky": {
            "type": "boolean",
            "title": "Is Flaky"
          },
          "flagged_by": {
            "title": "Flagged By",
            "type": "string",
            "nullable": true
          },
          "flagged_at": {
            "title": "Flagged At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "hint": {
            "title": "Hint",
            "type": "string",
            "enum": [
              "to_mark",
              "to_unmark",
              "broken"
            ],
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "test_object",
          "test_type",
          "scenario_name",
          "env",
          "score",
          "level",
          "state",
          "flip_rate",
          "retry_pass_rate",
          "runs_analyzed",
          "last_failure_at",
          "recent_outcomes",
          "last_suite_id",
          "is_flaky",
          "flagged_by",
          "flagged_at",
          "hint"
        ],
        "title": "FlakyScenarioRowOut"
      },
      "FlakySummaryOut": {
        "properties": {
          "to_mark": {
            "type": "integer",
            "title": "To Mark"
          },
          "to_unmark": {
            "type": "integer",
            "title": "To Unmark"
          },
          "broken": {
            "type": "integer",
            "title": "Broken"
          },
          "flagged": {
            "type": "integer",
            "title": "Flagged"
          },
          "analyzed": {
            "type": "integer",
            "title": "Analyzed"
          }
        },
        "type": "object",
        "required": [
          "to_mark",
          "to_unmark",
          "broken",
          "flagged",
          "analyzed"
        ],
        "title": "FlakySummaryOut"
      },
      "GenerateRequest": {
        "properties": {
          "requirement": {
            "type": "string",
            "title": "Requirement"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "language": {
            "type": "string",
            "title": "Language",
            "default": "it"
          },
          "max_scenarios": {
            "type": "integer",
            "maximum": 15.0,
            "minimum": 1.0,
            "title": "Max Scenarios",
            "default": 5
          }
        },
        "type": "object",
        "required": [
          "requirement",
          "title"
        ],
        "title": "GenerateRequest"
      },
      "GpdPositionSnapshotOut": {
        "properties": {
          "report_date": {
            "type": "string",
            "format": "date",
            "title": "Report Date"
          },
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "gpd": {
            "type": "integer",
            "title": "Gpd"
          },
          "gpd_payable": {
            "type": "integer",
            "title": "Gpd Payable"
          },
          "gpd4aca": {
            "type": "integer",
            "title": "Gpd4Aca"
          },
          "gpd4aca_payable": {
            "type": "integer",
            "title": "Gpd4Aca Payable"
          },
          "wisp": {
            "type": "integer",
            "title": "Wisp"
          },
          "pa_create_position": {
            "type": "integer",
            "title": "Pa Create Position"
          },
          "pa_create_position_payable": {
            "type": "integer",
            "title": "Pa Create Position Payable"
          }
        },
        "type": "object",
        "required": [
          "report_date",
          "total",
          "gpd",
          "gpd_payable",
          "gpd4aca",
          "gpd4aca_payable",
          "wisp",
          "pa_create_position",
          "pa_create_position_payable"
        ],
        "title": "GpdPositionSnapshotOut"
      },
      "GpdPositionSyncResponse": {
        "properties": {
          "status": {
            "type": "string",
            "title": "Status"
          },
          "item_count": {
            "type": "integer",
            "title": "Item Count"
          }
        },
        "type": "object",
        "required": [
          "status",
          "item_count"
        ],
        "title": "GpdPositionSyncResponse"
      },
      "GpdPositionSyncStatusOut": {
        "properties": {
          "item_count": {
            "type": "integer",
            "title": "Item Count"
          },
          "synced_at": {
            "type": "string",
            "format": "date-time",
            "title": "Synced At"
          }
        },
        "type": "object",
        "required": [
          "item_count",
          "synced_at"
        ],
        "title": "GpdPositionSyncStatusOut"
      },
      "GpdPositionsResponse": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/GpdPositionSnapshotOut"
            },
            "type": "array",
            "title": "Items"
          },
          "sync_status": {
            "$ref": "#/components/schemas/GpdPositionSyncStatusOut",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "items",
          "sync_status"
        ],
        "title": "GpdPositionsResponse"
      },
      "HTTPValidationError": {
        "properties": {
          "detail": {
            "items": {
              "$ref": "#/components/schemas/ValidationError"
            },
            "type": "array",
            "title": "Detail"
          }
        },
        "type": "object",
        "title": "HTTPValidationError"
      },
      "InboxItemOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "body": {
            "type": "string",
            "title": "Body"
          },
          "link": {
            "title": "Link",
            "type": "string",
            "nullable": true
          },
          "severity": {
            "type": "string",
            "enum": [
              "info",
              "warning",
              "critical"
            ],
            "title": "Severity"
          },
          "type": {
            "type": "string",
            "title": "Type"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "read_at": {
            "title": "Read At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "auto_read": {
            "type": "boolean",
            "title": "Auto Read"
          }
        },
        "type": "object",
        "required": [
          "id",
          "title",
          "body",
          "link",
          "severity",
          "type",
          "created_at",
          "read_at",
          "auto_read"
        ],
        "title": "InboxItemOut"
      },
      "InboxPageOut": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/InboxItemOut"
            },
            "type": "array",
            "title": "Items"
          },
          "next_cursor": {
            "title": "Next Cursor",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "items",
          "next_cursor"
        ],
        "title": "InboxPageOut"
      },
      "InboxSummaryOut": {
        "properties": {
          "unread": {
            "type": "integer",
            "title": "Unread"
          },
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "max_unread_severity": {
            "title": "Max Unread Severity",
            "type": "string",
            "enum": [
              "info",
              "warning",
              "critical"
            ],
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "unread",
          "total",
          "max_unread_severity"
        ],
        "title": "InboxSummaryOut"
      },
      "JiraAlert": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "summary": {
            "type": "string",
            "title": "Summary"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "days": {
            "type": "integer",
            "title": "Days"
          }
        },
        "type": "object",
        "required": [
          "key",
          "summary",
          "status",
          "days"
        ],
        "title": "JiraAlert"
      },
      "JiraEstimateDrift": {
        "properties": {
          "issues_with_estimate": {
            "type": "integer",
            "title": "Issues With Estimate"
          },
          "total_original_sec": {
            "type": "integer",
            "title": "Total Original Sec"
          },
          "total_spent_sec": {
            "type": "integer",
            "title": "Total Spent Sec"
          },
          "drift_sec": {
            "type": "integer",
            "title": "Drift Sec"
          },
          "by_assignee": {
            "items": {
              "$ref": "#/components/schemas/EstimateDriftGroup"
            },
            "type": "array",
            "title": "By Assignee"
          },
          "by_type": {
            "items": {
              "$ref": "#/components/schemas/EstimateDriftGroup"
            },
            "type": "array",
            "title": "By Type"
          },
          "items": {
            "items": {
              "$ref": "#/components/schemas/EstimateDriftItem"
            },
            "type": "array",
            "title": "Items"
          }
        },
        "type": "object",
        "required": [
          "issues_with_estimate",
          "total_original_sec",
          "total_spent_sec",
          "drift_sec",
          "by_assignee",
          "by_type",
          "items"
        ],
        "title": "JiraEstimateDrift"
      },
      "JiraOverview": {
        "properties": {
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "by_status": {
            "items": {
              "$ref": "#/components/schemas/NameCount"
            },
            "type": "array",
            "title": "By Status"
          },
          "by_component": {
            "items": {
              "$ref": "#/components/schemas/NameCount"
            },
            "type": "array",
            "title": "By Component"
          },
          "by_type": {
            "items": {
              "$ref": "#/components/schemas/TypeCount"
            },
            "type": "array",
            "title": "By Type"
          },
          "by_assignee": {
            "items": {
              "$ref": "#/components/schemas/NameCount"
            },
            "type": "array",
            "title": "By Assignee"
          },
          "alerts_no_estimate": {
            "items": {
              "$ref": "#/components/schemas/JiraAlert"
            },
            "type": "array",
            "title": "Alerts No Estimate"
          },
          "alerts_backlog_old": {
            "items": {
              "$ref": "#/components/schemas/JiraAlert"
            },
            "type": "array",
            "title": "Alerts Backlog Old"
          },
          "alerts_blocked_old": {
            "items": {
              "$ref": "#/components/schemas/JiraAlert"
            },
            "type": "array",
            "title": "Alerts Blocked Old"
          },
          "alerts_open_old": {
            "items": {
              "$ref": "#/components/schemas/JiraAlert"
            },
            "type": "array",
            "title": "Alerts Open Old"
          },
          "alerts_in_progress_old": {
            "items": {
              "$ref": "#/components/schemas/JiraAlert"
            },
            "type": "array",
            "title": "Alerts In Progress Old"
          }
        },
        "type": "object",
        "required": [
          "total",
          "by_status",
          "by_component",
          "by_type",
          "by_assignee",
          "alerts_no_estimate",
          "alerts_backlog_old",
          "alerts_blocked_old",
          "alerts_open_old",
          "alerts_in_progress_old"
        ],
        "title": "JiraOverview"
      },
      "JiraTrend": {
        "properties": {
          "weeks": {
            "items": {
              "$ref": "#/components/schemas/TrendWeek"
            },
            "type": "array",
            "title": "Weeks"
          }
        },
        "type": "object",
        "required": [
          "weeks"
        ],
        "title": "JiraTrend"
      },
      "ManualSyncIn": {
        "properties": {
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "user"
        ],
        "title": "ManualSyncIn"
      },
      "ManualVersionsIn": {
        "properties": {
          "DEV": {
            "title": "Dev",
            "type": "string",
            "maxLength": 100,
            "nullable": true
          },
          "UAT": {
            "title": "Uat",
            "type": "string",
            "maxLength": 100,
            "nullable": true
          },
          "PROD": {
            "title": "Prod",
            "type": "string",
            "maxLength": 100,
            "nullable": true
          }
        },
        "type": "object",
        "title": "ManualVersionsIn",
        "description": "Manually entered versions; only the keys actually sent are applied (null/empty clears)."
      },
      "MarkReadOut": {
        "properties": {
          "updated": {
            "type": "integer",
            "title": "Updated"
          }
        },
        "type": "object",
        "required": [
          "updated"
        ],
        "title": "MarkReadOut"
      },
      "NameCount": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "count": {
            "type": "integer",
            "title": "Count"
          }
        },
        "type": "object",
        "required": [
          "name",
          "count"
        ],
        "title": "NameCount"
      },
      "NrtLaunchOptionsOut": {
        "properties": {
          "available": {
            "type": "boolean",
            "title": "Available"
          },
          "suites": {
            "items": {
              "$ref": "#/components/schemas/NrtSuiteOut"
            },
            "type": "array",
            "title": "Suites"
          }
        },
        "type": "object",
        "required": [
          "available",
          "suites"
        ],
        "title": "NrtLaunchOptionsOut",
        "description": "Suites the NRT workflow can run, with the environments each one supports.\n\n`available` is false when the registry could not be read: the client must then not\nrestrict the choice, because the launch does not validate in that case either."
      },
      "NrtListObject": {
        "properties": {
          "test_run": {
            "$ref": "#/components/schemas/TestRunOut",
            "nullable": true
          },
          "test_suite": {
            "$ref": "#/components/schemas/TestSuiteOut",
            "nullable": true
          }
        },
        "type": "object",
        "title": "NrtListObject"
      },
      "NrtRunCreate": {
        "properties": {
          "suites": {
            "anyOf": [
              {
                "type": "string",
                "const": "all"
              },
              {
                "items": {
                  "type": "string",
                  "pattern": "^[a-z0-9][a-z0-9_-]{0,63}$"
                },
                "type": "array"
              }
            ],
            "title": "Suites",
            "default": "all"
          },
          "target_env": {
            "type": "string",
            "enum": [
              "dev",
              "uat"
            ],
            "title": "Target Env",
            "default": "uat"
          }
        },
        "type": "object",
        "title": "NrtRunCreate",
        "description": "Launch of the NRT workflow: every suite configured for the environment, or a selection."
      },
      "NrtSuiteOut": {
        "properties": {
          "id": {
            "type": "string",
            "title": "Id"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "envs": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Envs"
          }
        },
        "type": "object",
        "required": [
          "id",
          "label",
          "envs"
        ],
        "title": "NrtSuiteOut"
      },
      "NrtWithLatestRunOut": {
        "properties": {
          "suite": {
            "$ref": "#/components/schemas/TestSuiteOut"
          },
          "latest_run": {
            "$ref": "#/components/schemas/TestRunOut",
            "nullable": true
          },
          "trend": {
            "items": {
              "type": "number"
            },
            "type": "array",
            "title": "Trend"
          }
        },
        "type": "object",
        "required": [
          "suite",
          "latest_run",
          "trend"
        ],
        "title": "NrtWithLatestRunOut"
      },
      "OllamaStatusOut": {
        "properties": {
          "running": {
            "type": "boolean",
            "title": "Running"
          },
          "url": {
            "type": "string",
            "title": "Url"
          }
        },
        "type": "object",
        "required": [
          "running",
          "url"
        ],
        "title": "OllamaStatusOut"
      },
      "OutcomePointOut": {
        "properties": {
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "ts": {
            "type": "string",
            "format": "date-time",
            "title": "Ts"
          },
          "outcome": {
            "type": "string",
            "enum": [
              "P",
              "R",
              "F"
            ],
            "title": "Outcome"
          }
        },
        "type": "object",
        "required": [
          "run_id",
          "ts",
          "outcome"
        ],
        "title": "OutcomePointOut"
      },
      "PaginatedResponse_FlakyScenarioRowOut_": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/FlakyScenarioRowOut"
            },
            "type": "array",
            "title": "Items"
          },
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "page": {
            "type": "integer",
            "title": "Page"
          },
          "page_size": {
            "type": "integer",
            "title": "Page Size"
          }
        },
        "type": "object",
        "required": [
          "items",
          "total",
          "page",
          "page_size"
        ],
        "title": "PaginatedResponse[FlakyScenarioRowOut]"
      },
      "PaginatedResponse_NrtListObject_": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/NrtListObject"
            },
            "type": "array",
            "title": "Items"
          },
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "page": {
            "type": "integer",
            "title": "Page"
          },
          "page_size": {
            "type": "integer",
            "title": "Page Size"
          }
        },
        "type": "object",
        "required": [
          "items",
          "total",
          "page",
          "page_size"
        ],
        "title": "PaginatedResponse[NrtListObject]"
      },
      "PaginatedResponse_ScenarioOut_": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/ScenarioOut"
            },
            "type": "array",
            "title": "Items"
          },
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "page": {
            "type": "integer",
            "title": "Page"
          },
          "page_size": {
            "type": "integer",
            "title": "Page Size"
          }
        },
        "type": "object",
        "required": [
          "items",
          "total",
          "page",
          "page_size"
        ],
        "title": "PaginatedResponse[ScenarioOut]"
      },
      "ParseRequest": {
        "properties": {
          "source_type": {
            "type": "string",
            "title": "Source Type"
          },
          "content": {
            "title": "Content",
            "type": "string",
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "nullable": true
          },
          "confluence_page_id": {
            "title": "Confluence Page Id",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "source_type"
        ],
        "title": "ParseRequest"
      },
      "ParseResponse": {
        "properties": {
          "text": {
            "type": "string",
            "title": "Text"
          }
        },
        "type": "object",
        "required": [
          "text"
        ],
        "title": "ParseResponse"
      },
      "PbtnDatasetOut": {
        "properties": {
          "query_data_id": {
            "type": "string",
            "title": "Query Data Id"
          },
          "domain": {
            "type": "string",
            "title": "Domain"
          },
          "sql": {
            "title": "Sql",
            "type": "string",
            "nullable": true
          },
          "rows": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Rows"
          },
          "has_data": {
            "type": "boolean",
            "title": "Has Data"
          }
        },
        "type": "object",
        "required": [
          "query_data_id",
          "domain",
          "sql",
          "rows",
          "has_data"
        ],
        "title": "PbtnDatasetOut"
      },
      "PbtnDomainStatusOut": {
        "properties": {
          "domain": {
            "type": "string",
            "title": "Domain"
          },
          "ok": {
            "type": "boolean",
            "title": "Ok"
          },
          "stale": {
            "type": "boolean",
            "title": "Stale"
          },
          "data_updated_at": {
            "title": "Data Updated At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "error": {
            "title": "Error",
            "type": "string",
            "nullable": true
          },
          "missing": {
            "type": "boolean",
            "title": "Missing",
            "default": false
          },
          "year": {
            "title": "Year",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "domain",
          "ok",
          "stale",
          "data_updated_at",
          "error"
        ],
        "title": "PbtnDomainStatusOut"
      },
      "PbtnSnapshotOut": {
        "properties": {
          "fetched_at": {
            "type": "string",
            "format": "date-time",
            "title": "Fetched At"
          },
          "domains": {
            "items": {
              "$ref": "#/components/schemas/PbtnDomainStatusOut"
            },
            "type": "array",
            "title": "Domains"
          },
          "datasets": {
            "additionalProperties": {
              "$ref": "#/components/schemas/PbtnDatasetOut"
            },
            "type": "object",
            "title": "Datasets"
          },
          "years": {
            "additionalProperties": {
              "items": {
                "type": "integer"
              },
              "type": "array"
            },
            "type": "object",
            "title": "Years",
            "default": {}
          }
        },
        "type": "object",
        "required": [
          "fetched_at",
          "domains",
          "datasets"
        ],
        "title": "PbtnSnapshotOut"
      },
      "PendingRunsOut": {
        "properties": {
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "nrt": {
            "type": "integer",
            "title": "Nrt"
          },
          "qg": {
            "type": "integer",
            "title": "Qg"
          }
        },
        "type": "object",
        "required": [
          "total",
          "nrt",
          "qg"
        ],
        "title": "PendingRunsOut",
        "description": "Runs waiting for review (revision result PENDING) that reviewers can act on in the portal."
      },
      "ProductGroupOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "applications": {
            "items": {
              "$ref": "#/components/schemas/ApplicationRowOut"
            },
            "type": "array",
            "title": "Applications"
          }
        },
        "type": "object",
        "required": [
          "id",
          "name",
          "applications"
        ],
        "title": "ProductGroupOut"
      },
      "ProductIn": {
        "properties": {
          "name": {
            "type": "string",
            "minLength": 1,
            "title": "Name"
          },
          "area": {
            "type": "string",
            "enum": [
              "CORE",
              "TOUCHPOINT"
            ],
            "title": "Area"
          },
          "hidden": {
            "type": "boolean",
            "title": "Hidden",
            "default": false
          },
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "name",
          "area",
          "user"
        ],
        "title": "ProductIn"
      },
      "ProductOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "area": {
            "type": "string",
            "title": "Area"
          },
          "hidden": {
            "type": "boolean",
            "title": "Hidden"
          },
          "application_count": {
            "type": "integer",
            "title": "Application Count"
          }
        },
        "type": "object",
        "required": [
          "id",
          "name",
          "area",
          "hidden",
          "application_count"
        ],
        "title": "ProductOut"
      },
      "ProductPatch": {
        "properties": {
          "name": {
            "title": "Name",
            "type": "string",
            "minLength": 1,
            "nullable": true
          },
          "area": {
            "title": "Area",
            "type": "string",
            "enum": [
              "CORE",
              "TOUCHPOINT"
            ],
            "nullable": true
          },
          "hidden": {
            "title": "Hidden",
            "type": "boolean",
            "nullable": true
          },
          "user": {
            "type": "string",
            "minLength": 1,
            "title": "User"
          }
        },
        "type": "object",
        "required": [
          "user"
        ],
        "title": "ProductPatch"
      },
      "ProjectCreate": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "name"
        ],
        "title": "ProjectCreate"
      },
      "ProjectOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "scenario_count": {
            "type": "integer",
            "title": "Scenario Count",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "id",
          "name",
          "description",
          "created_at",
          "updated_at"
        ],
        "title": "ProjectOut"
      },
      "ProjectUpdate": {
        "properties": {
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "ProjectUpdate"
      },
      "PspFeeListResponse": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/PspFeeServiceOut"
            },
            "type": "array",
            "title": "Items"
          },
          "sync_status": {
            "$ref": "#/components/schemas/PspFeeSyncStatusOut",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "items",
          "sync_status"
        ],
        "title": "PspFeeListResponse"
      },
      "PspFeeServiceOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "psp_id": {
            "type": "string",
            "title": "Psp Id"
          },
          "psp_rag_soc": {
            "type": "string",
            "title": "Psp Rag Soc"
          },
          "codice_abi": {
            "type": "string",
            "title": "Codice Abi"
          },
          "nome_servizio": {
            "type": "string",
            "title": "Nome Servizio"
          },
          "descrizione_canale_mod_pag": {
            "type": "string",
            "title": "Descrizione Canale Mod Pag"
          },
          "inf_desc_serv": {
            "type": "string",
            "title": "Inf Desc Serv"
          },
          "inf_url_canale": {
            "title": "Inf Url Canale",
            "type": "string",
            "nullable": true
          },
          "url_informazioni_psp": {
            "title": "Url Informazioni Psp",
            "type": "string",
            "nullable": true
          },
          "tipo_vers_cod": {
            "type": "string",
            "title": "Tipo Vers Cod"
          },
          "canale_mod_pag": {
            "type": "string",
            "title": "Canale Mod Pag"
          },
          "canale_mod_pag_code": {
            "type": "integer",
            "title": "Canale Mod Pag Code"
          },
          "importo_minimo": {
            "title": "Importo Minimo",
            "type": "number",
            "nullable": true
          },
          "importo_massimo": {
            "title": "Importo Massimo",
            "type": "number",
            "nullable": true
          },
          "costo_fisso": {
            "title": "Costo Fisso",
            "type": "number",
            "nullable": true
          },
          "on_us": {
            "type": "boolean",
            "title": "On Us"
          },
          "carte": {
            "type": "boolean",
            "title": "Carte"
          },
          "conto": {
            "type": "boolean",
            "title": "Conto"
          },
          "altri_wisp": {
            "type": "boolean",
            "title": "Altri Wisp"
          },
          "altri_io": {
            "type": "boolean",
            "title": "Altri Io"
          },
          "conto_app": {
            "type": "boolean",
            "title": "Conto App"
          },
          "carte_app": {
            "type": "boolean",
            "title": "Carte App"
          },
          "is_duplicated": {
            "type": "boolean",
            "title": "Is Duplicated"
          }
        },
        "type": "object",
        "required": [
          "id",
          "psp_id",
          "psp_rag_soc",
          "codice_abi",
          "nome_servizio",
          "descrizione_canale_mod_pag",
          "inf_desc_serv",
          "inf_url_canale",
          "url_informazioni_psp",
          "tipo_vers_cod",
          "canale_mod_pag",
          "canale_mod_pag_code",
          "importo_minimo",
          "importo_massimo",
          "costo_fisso",
          "on_us",
          "carte",
          "conto",
          "altri_wisp",
          "altri_io",
          "conto_app",
          "carte_app",
          "is_duplicated"
        ],
        "title": "PspFeeServiceOut"
      },
      "PspFeeSyncResponse": {
        "properties": {
          "status": {
            "type": "string",
            "title": "Status"
          },
          "item_count": {
            "type": "integer",
            "title": "Item Count"
          }
        },
        "type": "object",
        "required": [
          "status",
          "item_count"
        ],
        "title": "PspFeeSyncResponse"
      },
      "PspFeeSyncStatusOut": {
        "properties": {
          "last_run": {
            "type": "string",
            "title": "Last Run"
          },
          "notebook_version": {
            "type": "string",
            "title": "Notebook Version"
          },
          "item_count": {
            "type": "integer",
            "title": "Item Count"
          },
          "synced_at": {
            "type": "string",
            "format": "date-time",
            "title": "Synced At"
          }
        },
        "type": "object",
        "required": [
          "last_run",
          "notebook_version",
          "item_count",
          "synced_at"
        ],
        "title": "PspFeeSyncStatusOut"
      },
      "QualityGateRunCreate": {
        "properties": {
          "test_suite": {
            "type": "string",
            "pattern": "^[a-z0-9][a-z0-9_-]{0,63}$",
            "title": "Test Suite"
          },
          "test_type": {
            "type": "string",
            "enum": [
              "integration",
              "e2e",
              "api"
            ],
            "title": "Test Type",
            "default": "integration"
          },
          "environment": {
            "type": "string",
            "enum": [
              "dev",
              "uat"
            ],
            "title": "Environment",
            "default": "uat"
          },
          "tags": {
            "type": "string",
            "pattern": "^[@A-Za-z0-9_,.~-]{0,200}$",
            "title": "Tags",
            "default": "@runnable"
          },
          "allure": {
            "type": "boolean",
            "title": "Allure",
            "default": true
          }
        },
        "type": "object",
        "required": [
          "test_suite"
        ],
        "title": "QualityGateRunCreate"
      },
      "QualityGateRunOut": {
        "properties": {
          "correlation_id": {
            "type": "string",
            "title": "Correlation Id"
          },
          "run_name": {
            "type": "string",
            "title": "Run Name"
          },
          "actions_url": {
            "type": "string",
            "title": "Actions Url"
          }
        },
        "type": "object",
        "required": [
          "correlation_id",
          "run_name",
          "actions_url"
        ],
        "title": "QualityGateRunOut"
      },
      "QualityGateRunStatus": {
        "properties": {
          "correlation_id": {
            "type": "string",
            "title": "Correlation Id"
          },
          "run_name": {
            "type": "string",
            "title": "Run Name"
          },
          "state": {
            "type": "string",
            "enum": [
              "pending",
              "queued",
              "in_progress",
              "completed"
            ],
            "title": "State"
          },
          "conclusion": {
            "title": "Conclusion",
            "type": "string",
            "nullable": true
          },
          "html_url": {
            "title": "Html Url",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "title": "Created At",
            "type": "string",
            "nullable": true
          },
          "updated_at": {
            "title": "Updated At",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "correlation_id",
          "run_name",
          "state"
        ],
        "title": "QualityGateRunStatus",
        "description": "Live state of a launched run, read from GitHub Actions.\n\n``pending`` means GitHub has not listed the run yet (dispatch is asynchronous).\n``conclusion`` is only set once ``state`` is ``completed``."
      },
      "QualityGateScenarioOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "scenario_name": {
            "title": "Scenario Name",
            "type": "string",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          },
          "duration_ms": {
            "title": "Duration Ms",
            "type": "integer",
            "nullable": true
          },
          "retries": {
            "title": "Retries",
            "type": "integer",
            "nullable": true
          },
          "error_message": {
            "title": "Error Message",
            "type": "string",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id"
        ],
        "title": "QualityGateScenarioOut",
        "description": "A scenario of a Quality Gate run, without the (large) raw Allure payload."
      },
      "QualityGateSuitesOut": {
        "properties": {
          "available": {
            "type": "boolean",
            "title": "Available"
          },
          "suites": {
            "additionalProperties": {
              "items": {
                "type": "string"
              },
              "type": "array"
            },
            "type": "object",
            "title": "Suites"
          }
        },
        "type": "object",
        "required": [
          "available",
          "suites"
        ],
        "title": "QualityGateSuitesOut",
        "description": "Suites that can be launched and the test types each one has in the TAS repository.\n\n`available` is false when the repository could not be read: the client must then not\nrestrict the choice, because the launch itself does not validate in that case either."
      },
      "ResourceAbsenceCreate": {
        "properties": {
          "resource_id": {
            "type": "string",
            "format": "uuid",
            "title": "Resource Id"
          },
          "absence_date": {
            "type": "string",
            "format": "date",
            "title": "Absence Date"
          },
          "absence_type": {
            "type": "string",
            "title": "Absence Type",
            "default": "ferie"
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "resource_id",
          "absence_date"
        ],
        "title": "ResourceAbsenceCreate"
      },
      "ResourceAbsenceOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "resource_id": {
            "type": "string",
            "format": "uuid",
            "title": "Resource Id"
          },
          "absence_date": {
            "type": "string",
            "format": "date",
            "title": "Absence Date"
          },
          "absence_type": {
            "type": "string",
            "title": "Absence Type"
          },
          "source": {
            "type": "string",
            "title": "Source"
          },
          "confluence_event_id": {
            "title": "Confluence Event Id",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "resource_id",
          "absence_date",
          "absence_type",
          "source",
          "confluence_event_id",
          "note",
          "created_at"
        ],
        "title": "ResourceAbsenceOut"
      },
      "ResourceCostRow": {
        "properties": {
          "resource_id": {
            "type": "string",
            "format": "uuid",
            "title": "Resource Id"
          },
          "full_name": {
            "type": "string",
            "title": "Full Name"
          },
          "company": {
            "type": "string",
            "title": "Company"
          },
          "role": {
            "type": "string",
            "title": "Role"
          },
          "working_days": {
            "type": "integer",
            "title": "Working Days"
          },
          "absence_days": {
            "type": "integer",
            "title": "Absence Days"
          },
          "billable_days": {
            "type": "integer",
            "title": "Billable Days"
          },
          "daily_rate": {
            "type": "number",
            "title": "Daily Rate"
          },
          "total_cost": {
            "type": "number",
            "title": "Total Cost"
          }
        },
        "type": "object",
        "required": [
          "resource_id",
          "full_name",
          "company",
          "role",
          "working_days",
          "absence_days",
          "billable_days",
          "daily_rate",
          "total_cost"
        ],
        "title": "ResourceCostRow"
      },
      "RevisionResultEnum": {
        "type": "string",
        "enum": [
          "OK",
          "KO",
          "PENDING"
        ],
        "title": "RevisionResultEnum"
      },
      "RoleMatrixResponse": {
        "properties": {
          "roles": {
            "items": {
              "$ref": "#/components/schemas/RoleOut"
            },
            "type": "array",
            "title": "Roles"
          },
          "catalog": {
            "items": {
              "$ref": "#/components/schemas/ActionCatalogEntry"
            },
            "type": "array",
            "title": "Catalog"
          },
          "matrix": {
            "additionalProperties": {
              "additionalProperties": {
                "type": "boolean"
              },
              "type": "object"
            },
            "type": "object",
            "title": "Matrix"
          }
        },
        "type": "object",
        "required": [
          "roles",
          "catalog",
          "matrix"
        ],
        "title": "RoleMatrixResponse"
      },
      "RoleOut": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "is_system": {
            "type": "boolean",
            "title": "Is System"
          }
        },
        "type": "object",
        "required": [
          "key",
          "label",
          "is_system"
        ],
        "title": "RoleOut"
      },
      "RolePermissionUpdate": {
        "properties": {
          "permissions": {
            "additionalProperties": {
              "type": "boolean"
            },
            "type": "object",
            "title": "Permissions"
          }
        },
        "type": "object",
        "required": [
          "permissions"
        ],
        "title": "RolePermissionUpdate"
      },
      "RunRefOut": {
        "properties": {
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "kind": {
            "type": "string",
            "enum": [
              "NRT",
              "QG",
              "TAS"
            ],
            "title": "Kind"
          },
          "outcome": {
            "type": "string",
            "enum": [
              "PASSED",
              "FAILED",
              "NEUTRAL"
            ],
            "title": "Outcome"
          },
          "needs_review": {
            "type": "boolean",
            "title": "Needs Review"
          },
          "trigger_type": {
            "title": "Trigger Type",
            "type": "string",
            "nullable": true
          },
          "timestamp_start": {
            "title": "Timestamp Start",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "passed": {
            "title": "Passed",
            "type": "integer",
            "nullable": true
          },
          "failed": {
            "title": "Failed",
            "type": "integer",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "gha_run_url": {
            "title": "Gha Run Url",
            "type": "string",
            "nullable": true
          },
          "hub_url": {
            "type": "string",
            "title": "Hub Url"
          }
        },
        "type": "object",
        "required": [
          "run_id",
          "kind",
          "outcome",
          "needs_review",
          "trigger_type",
          "timestamp_start",
          "passed",
          "failed",
          "allure_url",
          "gha_run_url",
          "hub_url"
        ],
        "title": "RunRefOut"
      },
      "SanpEnvironment": {
        "type": "string",
        "enum": [
          "SANP",
          "COLLAUDO",
          "PRODUZIONE"
        ],
        "title": "SanpEnvironment"
      },
      "SanpHealthChangeOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "level": {
            "type": "integer",
            "title": "Level"
          },
          "severity": {
            "$ref": "#/components/schemas/SanpSeverity"
          },
          "rule_id": {
            "type": "string",
            "title": "Rule Id"
          },
          "message": {
            "type": "string",
            "title": "Message"
          },
          "path": {
            "title": "Path",
            "type": "string",
            "nullable": true
          },
          "operation": {
            "title": "Operation",
            "type": "string",
            "nullable": true
          },
          "section": {
            "title": "Section",
            "type": "string",
            "nullable": true
          },
          "comment": {
            "title": "Comment",
            "type": "string",
            "nullable": true
          },
          "change_order": {
            "type": "integer",
            "title": "Change Order"
          }
        },
        "type": "object",
        "required": [
          "id",
          "level",
          "severity",
          "rule_id",
          "message",
          "path",
          "operation",
          "section",
          "comment",
          "change_order"
        ],
        "title": "SanpHealthChangeOut"
      },
      "SanpHealthLatestResponse": {
        "properties": {
          "report": {
            "$ref": "#/components/schemas/SanpHealthReportDetailOut",
            "nullable": true
          },
          "is_stale": {
            "type": "boolean",
            "title": "Is Stale"
          },
          "stale_reason": {
            "title": "Stale Reason",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "report",
          "is_stale",
          "stale_reason"
        ],
        "title": "SanpHealthLatestResponse"
      },
      "SanpHealthMatrixCellOut": {
        "properties": {
          "id": {
            "title": "Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "environment": {
            "$ref": "#/components/schemas/SanpEnvironment"
          },
          "status": {
            "$ref": "#/components/schemas/SanpResultStatus"
          },
          "source_branch": {
            "title": "Source Branch",
            "type": "string",
            "nullable": true
          },
          "target_apim": {
            "title": "Target Apim",
            "type": "string",
            "nullable": true
          },
          "display_name": {
            "title": "Display Name",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "error_count": {
            "type": "integer",
            "title": "Error Count"
          },
          "warning_count": {
            "type": "integer",
            "title": "Warning Count"
          },
          "info_count": {
            "type": "integer",
            "title": "Info Count"
          },
          "changes": {
            "items": {
              "$ref": "#/components/schemas/SanpHealthChangeOut"
            },
            "type": "array",
            "title": "Changes"
          }
        },
        "type": "object",
        "required": [
          "id",
          "environment",
          "status",
          "source_branch",
          "target_apim",
          "display_name",
          "description",
          "error_count",
          "warning_count",
          "info_count",
          "changes"
        ],
        "title": "SanpHealthMatrixCellOut"
      },
      "SanpHealthMatrixRowOut": {
        "properties": {
          "spec_name": {
            "type": "string",
            "title": "Spec Name"
          },
          "display_name": {
            "type": "string",
            "title": "Display Name"
          },
          "description": {
            "type": "string",
            "title": "Description"
          },
          "sanp": {
            "$ref": "#/components/schemas/SanpHealthMatrixCellOut"
          },
          "collaudo": {
            "$ref": "#/components/schemas/SanpHealthMatrixCellOut"
          },
          "produzione": {
            "$ref": "#/components/schemas/SanpHealthMatrixCellOut"
          }
        },
        "type": "object",
        "required": [
          "spec_name",
          "display_name",
          "description",
          "sanp",
          "collaudo",
          "produzione"
        ],
        "title": "SanpHealthMatrixRowOut"
      },
      "SanpHealthReportDetailOut": {
        "properties": {
          "report": {
            "$ref": "#/components/schemas/SanpHealthRunOut"
          },
          "sanp_version": {
            "title": "Sanp Version",
            "type": "string",
            "nullable": true
          },
          "items": {
            "items": {
              "$ref": "#/components/schemas/SanpHealthMatrixRowOut"
            },
            "type": "array",
            "title": "Items"
          }
        },
        "type": "object",
        "required": [
          "report",
          "sanp_version",
          "items"
        ],
        "title": "SanpHealthReportDetailOut"
      },
      "SanpHealthReportsResponse": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/SanpHealthRunOut"
            },
            "type": "array",
            "title": "Items"
          }
        },
        "type": "object",
        "required": [
          "items"
        ],
        "title": "SanpHealthReportsResponse"
      },
      "SanpHealthRunOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "github_run_id": {
            "type": "integer",
            "title": "Github Run Id"
          },
          "run_number": {
            "type": "integer",
            "title": "Run Number"
          },
          "head_sha": {
            "type": "string",
            "title": "Head Sha"
          },
          "workflow_branch": {
            "type": "string",
            "title": "Workflow Branch"
          },
          "conclusion": {
            "type": "string",
            "title": "Conclusion"
          },
          "html_url": {
            "type": "string",
            "title": "Html Url"
          },
          "started_at": {
            "type": "string",
            "format": "date-time",
            "title": "Started At"
          },
          "completed_at": {
            "type": "string",
            "format": "date-time",
            "title": "Completed At"
          },
          "synced_at": {
            "type": "string",
            "format": "date-time",
            "title": "Synced At"
          },
          "import_status": {
            "$ref": "#/components/schemas/SanpImportStatus"
          },
          "error_message": {
            "title": "Error Message",
            "type": "string",
            "nullable": true
          },
          "error_count": {
            "type": "integer",
            "title": "Error Count"
          },
          "warning_count": {
            "type": "integer",
            "title": "Warning Count"
          },
          "info_count": {
            "type": "integer",
            "title": "Info Count"
          }
        },
        "type": "object",
        "required": [
          "id",
          "github_run_id",
          "run_number",
          "head_sha",
          "workflow_branch",
          "conclusion",
          "html_url",
          "started_at",
          "completed_at",
          "synced_at",
          "import_status",
          "error_message",
          "error_count",
          "warning_count",
          "info_count"
        ],
        "title": "SanpHealthRunOut"
      },
      "SanpHealthSyncResult": {
        "properties": {
          "status": {
            "$ref": "#/components/schemas/SanpImportStatus"
          },
          "imported_run_count": {
            "type": "integer",
            "title": "Imported Run Count"
          },
          "errors": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Errors"
          }
        },
        "type": "object",
        "required": [
          "status",
          "imported_run_count",
          "errors"
        ],
        "title": "SanpHealthSyncResult"
      },
      "SanpHealthSyncStatusOut": {
        "properties": {
          "last_attempt_at": {
            "type": "string",
            "format": "date-time",
            "title": "Last Attempt At"
          },
          "last_success_at": {
            "title": "Last Success At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_error": {
            "title": "Last Error",
            "type": "string",
            "nullable": true
          },
          "imported_run_count": {
            "type": "integer",
            "title": "Imported Run Count"
          }
        },
        "type": "object",
        "required": [
          "last_attempt_at",
          "last_success_at",
          "last_error",
          "imported_run_count"
        ],
        "title": "SanpHealthSyncStatusOut"
      },
      "SanpImportStatus": {
        "type": "string",
        "enum": [
          "complete",
          "partial",
          "failed"
        ],
        "title": "SanpImportStatus"
      },
      "SanpResultStatus": {
        "type": "string",
        "enum": [
          "KO",
          "WARNING",
          "INFO",
          "OK",
          "NOT_CONFIGURED"
        ],
        "title": "SanpResultStatus"
      },
      "SanpSeverity": {
        "type": "string",
        "enum": [
          "error",
          "warning",
          "info"
        ],
        "title": "SanpSeverity"
      },
      "ScenarioCreate": {
        "properties": {
          "project_id": {
            "type": "string",
            "format": "uuid",
            "title": "Project Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "requirement": {
            "type": "string",
            "title": "Requirement"
          },
          "source_type": {
            "type": "string",
            "title": "Source Type"
          },
          "source_ref": {
            "title": "Source Ref",
            "type": "string",
            "nullable": true
          },
          "gherkin": {
            "type": "string",
            "title": "Gherkin"
          },
          "tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Tags",
            "default": []
          },
          "status": {
            "type": "string",
            "title": "Status",
            "default": "draft"
          },
          "ai_provider": {
            "type": "string",
            "title": "Ai Provider"
          },
          "ai_model": {
            "type": "string",
            "title": "Ai Model"
          },
          "generation_time_ms": {
            "title": "Generation Time Ms",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "project_id",
          "title",
          "requirement",
          "source_type",
          "gherkin",
          "ai_provider",
          "ai_model"
        ],
        "title": "ScenarioCreate"
      },
      "ScenarioOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "project_id": {
            "type": "string",
            "format": "uuid",
            "title": "Project Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "requirement": {
            "type": "string",
            "title": "Requirement"
          },
          "source_type": {
            "type": "string",
            "title": "Source Type"
          },
          "source_ref": {
            "title": "Source Ref",
            "type": "string",
            "nullable": true
          },
          "gherkin": {
            "type": "string",
            "title": "Gherkin"
          },
          "tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Tags"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "ai_provider": {
            "type": "string",
            "title": "Ai Provider"
          },
          "ai_model": {
            "type": "string",
            "title": "Ai Model"
          },
          "generation_time_ms": {
            "title": "Generation Time Ms",
            "type": "integer",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "project_id",
          "title",
          "requirement",
          "source_type",
          "source_ref",
          "gherkin",
          "tags",
          "status",
          "ai_provider",
          "ai_model",
          "generation_time_ms",
          "created_at",
          "updated_at"
        ],
        "title": "ScenarioOut"
      },
      "ScenarioStatusEnum": {
        "type": "string",
        "enum": [
          "PASSED",
          "FAILED",
          "BROKEN",
          "SKIPPED"
        ],
        "title": "ScenarioStatusEnum"
      },
      "ScenarioUpdate": {
        "properties": {
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "gherkin": {
            "title": "Gherkin",
            "type": "string",
            "nullable": true
          },
          "tags": {
            "title": "Tags",
            "items": {
              "type": "string"
            },
            "type": "array",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "ScenarioUpdate"
      },
      "SettingsOut": {
        "properties": {
          "ai_provider": {
            "type": "string",
            "title": "Ai Provider"
          },
          "claude_api_key_set": {
            "type": "boolean",
            "title": "Claude Api Key Set"
          },
          "claude_model": {
            "type": "string",
            "title": "Claude Model"
          },
          "ollama_base_url": {
            "type": "string",
            "title": "Ollama Base Url"
          },
          "ollama_model": {
            "type": "string",
            "title": "Ollama Model"
          },
          "confluence_email": {
            "title": "Confluence Email",
            "type": "string",
            "nullable": true
          },
          "confluence_token_set": {
            "type": "boolean",
            "title": "Confluence Token Set"
          },
          "gherkin_language": {
            "type": "string",
            "title": "Gherkin Language"
          },
          "max_scenarios": {
            "type": "integer",
            "title": "Max Scenarios"
          }
        },
        "type": "object",
        "required": [
          "ai_provider",
          "claude_api_key_set",
          "claude_model",
          "ollama_base_url",
          "ollama_model",
          "confluence_email",
          "confluence_token_set",
          "gherkin_language",
          "max_scenarios"
        ],
        "title": "SettingsOut"
      },
      "SettingsUpdate": {
        "properties": {
          "ai_provider": {
            "title": "Ai Provider",
            "type": "string",
            "nullable": true
          },
          "claude_api_key": {
            "title": "Claude Api Key",
            "type": "string",
            "nullable": true
          },
          "claude_model": {
            "title": "Claude Model",
            "type": "string",
            "nullable": true
          },
          "ollama_base_url": {
            "title": "Ollama Base Url",
            "type": "string",
            "nullable": true
          },
          "ollama_model": {
            "title": "Ollama Model",
            "type": "string",
            "nullable": true
          },
          "confluence_email": {
            "title": "Confluence Email",
            "type": "string",
            "nullable": true
          },
          "confluence_api_token": {
            "title": "Confluence Api Token",
            "type": "string",
            "nullable": true
          },
          "gherkin_language": {
            "title": "Gherkin Language",
            "type": "string",
            "nullable": true
          },
          "max_scenarios": {
            "title": "Max Scenarios",
            "type": "integer",
            "nullable": true
          }
        },
        "type": "object",
        "title": "SettingsUpdate"
      },
      "StackOut": {
        "properties": {
          "language": {
            "type": "string",
            "title": "Language"
          },
          "version": {
            "title": "Version",
            "type": "string",
            "nullable": true
          },
          "source": {
            "title": "Source",
            "type": "string",
            "nullable": true
          },
          "ref": {
            "title": "Ref",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "language",
          "version",
          "source",
          "ref"
        ],
        "title": "StackOut"
      },
      "StatusOut": {
        "properties": {
          "sync": {
            "$ref": "#/components/schemas/SyncStatusOut",
            "nullable": true
          },
          "areas": {
            "items": {
              "$ref": "#/components/schemas/AreaGroupOut"
            },
            "type": "array",
            "title": "Areas"
          }
        },
        "type": "object",
        "required": [
          "sync",
          "areas"
        ],
        "title": "StatusOut"
      },
      "SummaryOut": {
        "properties": {
          "total": {
            "type": "integer",
            "title": "Total"
          },
          "aligned": {
            "type": "integer",
            "title": "Aligned"
          },
          "drift": {
            "type": "integer",
            "title": "Drift"
          },
          "unreachable": {
            "type": "integer",
            "title": "Unreachable"
          },
          "untested": {
            "type": "integer",
            "title": "Untested"
          },
          "under_qa": {
            "type": "integer",
            "title": "Under Qa"
          },
          "last_success_at": {
            "title": "Last Success At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "total",
          "aligned",
          "drift",
          "unreachable",
          "untested",
          "under_qa",
          "last_success_at"
        ],
        "title": "SummaryOut"
      },
      "SyncLoginRequest": {
        "properties": {
          "email": {
            "type": "string",
            "title": "Email"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "idp_sub": {
            "title": "Idp Sub",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "email",
          "name"
        ],
        "title": "SyncLoginRequest"
      },
      "SyncLoginResponse": {
        "properties": {
          "role": {
            "type": "string",
            "title": "Role"
          },
          "is_active": {
            "type": "boolean",
            "title": "Is Active"
          }
        },
        "type": "object",
        "required": [
          "role",
          "is_active"
        ],
        "title": "SyncLoginResponse"
      },
      "SyncResult": {
        "properties": {
          "synced": {
            "type": "integer",
            "title": "Synced"
          },
          "errors": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Errors"
          },
          "period_start": {
            "title": "Period Start",
            "type": "string",
            "nullable": true
          },
          "period_end": {
            "title": "Period End",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "synced",
          "errors"
        ],
        "title": "SyncResult"
      },
      "SyncStatusOut": {
        "properties": {
          "status": {
            "type": "string",
            "title": "Status"
          },
          "trigger": {
            "type": "string",
            "title": "Trigger"
          },
          "requested_by": {
            "title": "Requested By",
            "type": "string",
            "nullable": true
          },
          "queued_at": {
            "title": "Queued At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "started_at": {
            "title": "Started At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "finished_at": {
            "title": "Finished At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_success_at": {
            "title": "Last Success At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "applications_checked": {
            "type": "integer",
            "title": "Applications Checked"
          },
          "reads_failed": {
            "type": "integer",
            "title": "Reads Failed"
          },
          "errors": {
            "items": {},
            "type": "array",
            "title": "Errors"
          },
          "in_progress": {
            "type": "boolean",
            "title": "In Progress",
            "description": "QUEUED or RUNNING and not stale (QUEUED > 10 min, RUNNING > 30 min).",
            "readOnly": true
          }
        },
        "type": "object",
        "required": [
          "status",
          "trigger",
          "requested_by",
          "queued_at",
          "started_at",
          "finished_at",
          "last_success_at",
          "applications_checked",
          "reads_failed",
          "errors",
          "in_progress"
        ],
        "title": "SyncStatusOut"
      },
      "TestExecutionCreate": {
        "properties": {
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "allure_id": {
            "title": "Allure Id",
            "type": "string",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          },
          "scenario_name": {
            "title": "Scenario Name",
            "type": "string",
            "nullable": true
          },
          "allure_report": {
            "title": "Allure Report",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "duration_ms": {
            "title": "Duration Ms",
            "type": "integer",
            "nullable": true
          },
          "error_message": {
            "title": "Error Message",
            "type": "string",
            "nullable": true
          },
          "retries": {
            "title": "Retries",
            "type": "integer",
            "nullable": true
          },
          "revision_note": {
            "title": "Revision Note",
            "type": "string",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "run_id"
        ],
        "title": "TestExecutionCreate"
      },
      "TestExecutionOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "allure_id": {
            "title": "Allure Id",
            "type": "string",
            "nullable": true
          },
          "status": {
            "$ref": "#/components/schemas/ScenarioStatusEnum",
            "nullable": true
          },
          "scenario_name": {
            "title": "Scenario Name",
            "type": "string",
            "nullable": true
          },
          "allure_report": {
            "title": "Allure Report",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "duration_ms": {
            "title": "Duration Ms",
            "type": "integer",
            "nullable": true
          },
          "error_message": {
            "title": "Error Message",
            "type": "string",
            "nullable": true
          },
          "retries": {
            "title": "Retries",
            "type": "integer",
            "nullable": true
          },
          "revision_note": {
            "title": "Revision Note",
            "type": "string",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "run_id"
        ],
        "title": "TestExecutionOut"
      },
      "TestRunCreate": {
        "properties": {
          "suite_id": {
            "type": "string",
            "title": "Suite Id"
          },
          "scenario_qty": {
            "title": "Scenario Qty",
            "type": "integer",
            "nullable": true
          },
          "passed_scenario": {
            "title": "Passed Scenario",
            "type": "integer",
            "nullable": true
          },
          "failed_scenario": {
            "title": "Failed Scenario",
            "type": "integer",
            "nullable": true
          },
          "broken_scenario": {
            "title": "Broken Scenario",
            "type": "integer",
            "nullable": true
          },
          "skipped_scenario": {
            "title": "Skipped Scenario",
            "type": "integer",
            "nullable": true
          },
          "timestamp_start": {
            "title": "Timestamp Start",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "timestamp_end": {
            "title": "Timestamp End",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "duration_ms": {
            "title": "Duration Ms",
            "type": "integer",
            "nullable": true
          },
          "env": {
            "title": "Env",
            "type": "string",
            "nullable": true
          },
          "trigger_type": {
            "title": "Trigger Type",
            "type": "string",
            "nullable": true
          },
          "test_version": {
            "title": "Test Version",
            "type": "string",
            "nullable": true
          },
          "test_origin": {
            "title": "Test Origin",
            "type": "string",
            "nullable": true
          },
          "revisioned": {
            "title": "Revisioned",
            "default": false,
            "type": "boolean",
            "nullable": true
          },
          "revision_date": {
            "title": "Revision Date",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "revisioned_by": {
            "title": "Revisioned By",
            "type": "string",
            "nullable": true
          },
          "revision_result": {
            "$ref": "#/components/schemas/RevisionResultEnum",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "product_issue": {
            "title": "Product Issue",
            "type": "string",
            "nullable": true
          },
          "product_issue_status": {
            "title": "Product Issue Status",
            "type": "string",
            "nullable": true
          },
          "qa_issue": {
            "title": "Qa Issue",
            "type": "string",
            "nullable": true
          },
          "qa_issue_status": {
            "title": "Qa Issue Status",
            "type": "string",
            "nullable": true
          },
          "gha_run_url": {
            "title": "Gha Run Url",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "suite_id"
        ],
        "title": "TestRunCreate"
      },
      "TestRunOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "suite_id": {
            "type": "string",
            "format": "uuid",
            "title": "Suite Id"
          },
          "scenario_qty": {
            "title": "Scenario Qty",
            "type": "integer",
            "nullable": true
          },
          "passed_scenario": {
            "title": "Passed Scenario",
            "type": "integer",
            "nullable": true
          },
          "failed_scenario": {
            "title": "Failed Scenario",
            "type": "integer",
            "nullable": true
          },
          "broken_scenario": {
            "title": "Broken Scenario",
            "type": "integer",
            "nullable": true
          },
          "skipped_scenario": {
            "title": "Skipped Scenario",
            "type": "integer",
            "nullable": true
          },
          "timestamp_start": {
            "title": "Timestamp Start",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "timestamp_end": {
            "title": "Timestamp End",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "duration_ms": {
            "title": "Duration Ms",
            "type": "integer",
            "nullable": true
          },
          "env": {
            "$ref": "#/components/schemas/EnvEnum",
            "nullable": true
          },
          "trigger_type": {
            "$ref": "#/components/schemas/TriggerTypeEnum",
            "nullable": true
          },
          "test_version": {
            "title": "Test Version",
            "type": "string",
            "nullable": true
          },
          "test_origin": {
            "title": "Test Origin",
            "type": "string",
            "nullable": true
          },
          "revisioned": {
            "title": "Revisioned",
            "default": false,
            "type": "boolean",
            "nullable": true
          },
          "revision_date": {
            "title": "Revision Date",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "revisioned_by": {
            "title": "Revisioned By",
            "type": "string",
            "nullable": true
          },
          "revision_result": {
            "$ref": "#/components/schemas/RevisionResultEnum",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "product_issue": {
            "title": "Product Issue",
            "type": "string",
            "nullable": true
          },
          "product_issue_status": {
            "title": "Product Issue Status",
            "type": "string",
            "nullable": true
          },
          "qa_issue": {
            "title": "Qa Issue",
            "type": "string",
            "nullable": true
          },
          "qa_issue_status": {
            "title": "Qa Issue Status",
            "type": "string",
            "nullable": true
          },
          "gha_run_url": {
            "title": "Gha Run Url",
            "type": "string",
            "nullable": true
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "suite_id"
        ],
        "title": "TestRunOut"
      },
      "TestSuiteCreate": {
        "properties": {
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "title": "Test Type"
          },
          "test_object_version": {
            "type": "string",
            "title": "Test Object Version"
          },
          "owner_team": {
            "title": "Owner Team",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "test_object",
          "test_type",
          "test_object_version"
        ],
        "title": "TestSuiteCreate"
      },
      "TestSuiteOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object": {
            "type": "string",
            "title": "Test Object"
          },
          "test_type": {
            "type": "string",
            "title": "Test Type"
          },
          "test_object_version": {
            "type": "string",
            "title": "Test Object Version"
          },
          "owner_team": {
            "title": "Owner Team",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object",
          "test_type",
          "test_object_version"
        ],
        "title": "TestSuiteOut"
      },
      "TicketStatusRefreshOut": {
        "properties": {
          "checked": {
            "type": "integer",
            "title": "Checked"
          },
          "updated": {
            "type": "integer",
            "title": "Updated"
          }
        },
        "type": "object",
        "required": [
          "checked",
          "updated"
        ],
        "title": "TicketStatusRefreshOut"
      },
      "TlAdoptOut": {
        "properties": {
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "alignment_pending": {
            "type": "boolean",
            "title": "Alignment Pending"
          },
          "pr_url": {
            "title": "Pr Url",
            "type": "string",
            "nullable": true
          },
          "pr_error": {
            "title": "Pr Error",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "feature_id",
          "code",
          "alignment_pending"
        ],
        "title": "TlAdoptOut"
      },
      "TlAdoptRequest": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "scope_code": {
            "title": "Scope Code",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlAdoptRequest"
      },
      "TlBranchPull": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlBranchPull"
      },
      "TlBranchPush": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "overwrite": {
            "type": "boolean",
            "title": "Overwrite",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlBranchPush"
      },
      "TlBranchSync": {
        "properties": {
          "branch": {
            "title": "Branch",
            "type": "string",
            "nullable": true
          },
          "state": {
            "type": "string",
            "enum": [
              "no_branch",
              "branch_missing",
              "file_missing",
              "in_sync",
              "hub_ahead",
              "repo_ahead",
              "diverged",
              "unreachable",
              "not_configured"
            ],
            "title": "State"
          },
          "hub_unsynced": {
            "type": "boolean",
            "title": "Hub Unsynced",
            "default": false
          },
          "repo_changed": {
            "type": "boolean",
            "title": "Repo Changed",
            "default": false
          },
          "compare_url": {
            "title": "Compare Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "state"
        ],
        "title": "TlBranchSync",
        "description": "Comparison of a draft with its working branch in the central repository."
      },
      "TlCommentCreate": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "body": {
            "type": "string",
            "title": "Body"
          },
          "scenario_id": {
            "title": "Scenario Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "body"
        ],
        "title": "TlCommentCreate"
      },
      "TlCommentOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "revision_id": {
            "type": "string",
            "format": "uuid",
            "title": "Revision Id"
          },
          "scenario_id": {
            "title": "Scenario Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "scenario_tag": {
            "title": "Scenario Tag",
            "type": "string",
            "nullable": true
          },
          "author": {
            "type": "string",
            "title": "Author"
          },
          "body": {
            "type": "string",
            "title": "Body"
          },
          "resolved": {
            "type": "boolean",
            "title": "Resolved"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "revision_id",
          "author",
          "body",
          "resolved",
          "created_at"
        ],
        "title": "TlCommentOut"
      },
      "TlCommentResolve": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "resolved": {
            "type": "boolean",
            "title": "Resolved"
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "resolved"
        ],
        "title": "TlCommentResolve"
      },
      "TlContributingScope": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "result_suite": {
            "title": "Result Suite",
            "type": "string",
            "nullable": true
          },
          "has_results": {
            "type": "boolean",
            "title": "Has Results",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "id",
          "code",
          "name"
        ],
        "title": "TlContributingScope",
        "description": "A scope linked to a traceability object: its scenarios cover the requirements."
      },
      "TlDeleteAffectedFeature": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "code"
        ],
        "title": "TlDeleteAffectedFeature"
      },
      "TlDeleteBlocker": {
        "properties": {
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "reason": {
            "type": "string",
            "enum": [
              "published",
              "pr_open"
            ],
            "title": "Reason"
          }
        },
        "type": "object",
        "required": [
          "feature_id",
          "code",
          "reason"
        ],
        "title": "TlDeleteBlocker"
      },
      "TlDeleteJiraIssue": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "role": {
            "type": "string",
            "enum": [
              "design",
              "impl",
              "qa_epic"
            ],
            "title": "Role"
          },
          "summary": {
            "title": "Summary",
            "type": "string",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "nullable": true
          },
          "feature_code": {
            "title": "Feature Code",
            "type": "string",
            "nullable": true
          },
          "default_selected": {
            "type": "boolean",
            "title": "Default Selected"
          }
        },
        "type": "object",
        "required": [
          "key",
          "role",
          "default_selected"
        ],
        "title": "TlDeleteJiraIssue"
      },
      "TlDeletePreview": {
        "properties": {
          "deletable": {
            "type": "boolean",
            "title": "Deletable"
          },
          "blockers": {
            "items": {
              "$ref": "#/components/schemas/TlDeleteBlocker"
            },
            "type": "array",
            "title": "Blockers"
          },
          "features": {
            "items": {
              "$ref": "#/components/schemas/TlDeleteAffectedFeature"
            },
            "type": "array",
            "title": "Features"
          },
          "scenario_count": {
            "type": "integer",
            "title": "Scenario Count"
          },
          "jira_issues": {
            "items": {
              "$ref": "#/components/schemas/TlDeleteJiraIssue"
            },
            "type": "array",
            "title": "Jira Issues"
          }
        },
        "type": "object",
        "required": [
          "deletable",
          "blockers",
          "features",
          "scenario_count",
          "jira_issues"
        ],
        "title": "TlDeletePreview"
      },
      "TlDeleteRequest": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "delete_jira_keys": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Delete Jira Keys",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlDeleteRequest"
      },
      "TlDeleteResult": {
        "properties": {
          "deleted_features": {
            "type": "integer",
            "title": "Deleted Features"
          },
          "jira_results": {
            "items": {
              "$ref": "#/components/schemas/TlJiraDeleteResult"
            },
            "type": "array",
            "title": "Jira Results"
          }
        },
        "type": "object",
        "required": [
          "deleted_features",
          "jira_results"
        ],
        "title": "TlDeleteResult"
      },
      "TlDocumentCreate": {
        "properties": {
          "kind": {
            "type": "string",
            "enum": [
              "brd",
              "srs"
            ],
            "title": "Kind"
          },
          "url": {
            "type": "string",
            "title": "Url"
          },
          "actor_email": {
            "title": "Actor Email",
            "type": "string",
            "nullable": true
          },
          "initiative": {
            "title": "Initiative",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "kind",
          "url"
        ],
        "title": "TlDocumentCreate"
      },
      "TlDocumentOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "kind": {
            "type": "string",
            "enum": [
              "brd",
              "srs"
            ],
            "title": "Kind"
          },
          "initiative": {
            "title": "Initiative",
            "type": "string",
            "nullable": true
          },
          "url": {
            "type": "string",
            "title": "Url"
          },
          "confluence_page_id": {
            "title": "Confluence Page Id",
            "type": "string",
            "nullable": true
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "doc_version": {
            "title": "Doc Version",
            "type": "integer",
            "nullable": true
          },
          "last_synced_at": {
            "title": "Last Synced At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_synced_by": {
            "title": "Last Synced By",
            "type": "string",
            "nullable": true
          },
          "requirement_count": {
            "type": "integer",
            "title": "Requirement Count",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object_id",
          "kind",
          "url"
        ],
        "title": "TlDocumentOut"
      },
      "TlExamples": {
        "properties": {
          "headers": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Headers"
          },
          "rows": {
            "items": {
              "items": {
                "type": "string"
              },
              "type": "array"
            },
            "type": "array",
            "title": "Rows",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "headers"
        ],
        "title": "TlExamples"
      },
      "TlExistingFeatureRef": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          }
        },
        "type": "object",
        "required": [
          "id",
          "code"
        ],
        "title": "TlExistingFeatureRef"
      },
      "TlFeatureCreate": {
        "properties": {
          "scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scope Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "design_owner_id": {
            "title": "Design Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "enum": [
              "integration",
              "e2e",
              "api"
            ],
            "nullable": true
          },
          "number": {
            "title": "Number",
            "type": "integer",
            "minimum": 1.0,
            "nullable": true
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "scope_id",
          "title",
          "actor_email"
        ],
        "title": "TlFeatureCreate"
      },
      "TlFeatureDetail": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "number": {
            "type": "integer",
            "title": "Number"
          },
          "status": {
            "$ref": "#/components/schemas/TlFeatureStatus"
          },
          "display_status": {
            "$ref": "#/components/schemas/TlFeatureStatus"
          },
          "is_running": {
            "type": "boolean",
            "title": "Is Running",
            "default": false
          },
          "scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scope Id"
          },
          "scope_code": {
            "type": "string",
            "title": "Scope Code"
          },
          "scope_name": {
            "title": "Scope Name",
            "type": "string",
            "nullable": true
          },
          "design_owner_id": {
            "title": "Design Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "reviewer_id": {
            "title": "Reviewer Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "impl_owner_id": {
            "title": "Impl Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "nullable": true
          },
          "jira_design_key": {
            "title": "Jira Design Key",
            "type": "string",
            "nullable": true
          },
          "jira_impl_key": {
            "title": "Jira Impl Key",
            "type": "string",
            "nullable": true
          },
          "created_by": {
            "type": "string",
            "title": "Created By"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "working_revision": {
            "$ref": "#/components/schemas/TlRevisionOut",
            "nullable": true
          },
          "published_revision": {
            "$ref": "#/components/schemas/TlRevisionOut",
            "nullable": true
          },
          "transitions": {
            "items": {
              "$ref": "#/components/schemas/TlTransitionOut"
            },
            "type": "array",
            "title": "Transitions",
            "default": []
          },
          "git_path": {
            "title": "Git Path",
            "type": "string",
            "nullable": true
          },
          "target_path": {
            "title": "Target Path",
            "type": "string",
            "nullable": true
          },
          "file_path": {
            "title": "File Path",
            "type": "string",
            "nullable": true
          },
          "open_issues": {
            "type": "integer",
            "title": "Open Issues",
            "default": 0
          },
          "jira": {
            "items": {
              "$ref": "#/components/schemas/TlJiraLink"
            },
            "type": "array",
            "title": "Jira",
            "default": []
          },
          "jira_history": {
            "items": {
              "$ref": "#/components/schemas/TlJiraHistoryRow"
            },
            "type": "array",
            "title": "Jira History",
            "default": []
          },
          "jira_error": {
            "title": "Jira Error",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_key": {
            "title": "Jira Qa Epic Key",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_effective": {
            "title": "Jira Qa Epic Effective",
            "type": "string",
            "nullable": true
          },
          "jira_warning": {
            "title": "Jira Warning",
            "type": "string",
            "nullable": true
          },
          "migration_note": {
            "title": "Migration Note",
            "type": "string",
            "nullable": true
          },
          "migrated_from": {
            "title": "Migrated From",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "alignment_pending": {
            "type": "boolean",
            "title": "Alignment Pending",
            "default": false
          },
          "import_source": {
            "title": "Import Source",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "code",
          "number",
          "status",
          "display_status",
          "scope_id",
          "scope_code",
          "created_by",
          "created_at",
          "updated_at"
        ],
        "title": "TlFeatureDetail"
      },
      "TlFeatureImportCreate": {
        "properties": {
          "source": {
            "type": "string",
            "enum": [
              "upload",
              "git"
            ],
            "title": "Source"
          },
          "filename": {
            "title": "Filename",
            "type": "string",
            "maxLength": 255,
            "nullable": true
          },
          "content": {
            "title": "Content",
            "type": "string",
            "maxLength": 1048576,
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "maxLength": 2000,
            "nullable": true
          },
          "scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scope Id"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "design_owner_id": {
            "title": "Design Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "enum": [
              "integration",
              "e2e",
              "api"
            ],
            "nullable": true
          },
          "number": {
            "title": "Number",
            "type": "integer",
            "minimum": 1.0,
            "nullable": true
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "target_path": {
            "title": "Target Path",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "source",
          "scope_id",
          "title",
          "actor_email"
        ],
        "title": "TlFeatureImportCreate"
      },
      "TlFeatureListItem": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "number": {
            "type": "integer",
            "title": "Number"
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "status": {
            "$ref": "#/components/schemas/TlFeatureStatus"
          },
          "display_status": {
            "$ref": "#/components/schemas/TlFeatureStatus"
          },
          "is_running": {
            "type": "boolean",
            "title": "Is Running",
            "default": false
          },
          "scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scope Id"
          },
          "scope_code": {
            "type": "string",
            "title": "Scope Code"
          },
          "scope_name": {
            "title": "Scope Name",
            "type": "string",
            "nullable": true
          },
          "design_owner_id": {
            "title": "Design Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "reviewer_id": {
            "title": "Reviewer Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "impl_owner_id": {
            "title": "Impl Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "nullable": true
          },
          "scenario_count": {
            "type": "integer",
            "title": "Scenario Count",
            "default": 0
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "deletable": {
            "type": "boolean",
            "title": "Deletable",
            "default": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "code",
          "number",
          "status",
          "display_status",
          "scope_id",
          "scope_code",
          "updated_at"
        ],
        "title": "TlFeatureListItem"
      },
      "TlFeatureNrt": {
        "properties": {
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "last_run_at": {
            "title": "Last Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "pass_rate": {
            "title": "Pass Rate",
            "type": "number",
            "nullable": true
          },
          "scenarios": {
            "items": {
              "$ref": "#/components/schemas/TlScenarioNrt"
            },
            "type": "array",
            "title": "Scenarios",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "feature_id"
        ],
        "title": "TlFeatureNrt"
      },
      "TlFeatureStatus": {
        "type": "string",
        "enum": [
          "draft",
          "in_review",
          "designed",
          "implemented",
          "running"
        ],
        "title": "TlFeatureStatus"
      },
      "TlFeatureUpdate": {
        "properties": {
          "design_owner_id": {
            "title": "Design Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "reviewer_id": {
            "title": "Reviewer Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "impl_owner_id": {
            "title": "Impl Owner Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "jira_design_key": {
            "title": "Jira Design Key",
            "type": "string",
            "nullable": true
          },
          "jira_impl_key": {
            "title": "Jira Impl Key",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_key": {
            "title": "Jira Qa Epic Key",
            "type": "string",
            "nullable": true
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "enum": [
              "integration",
              "e2e",
              "api"
            ],
            "nullable": true
          },
          "migration_note": {
            "title": "Migration Note",
            "type": "string",
            "maxLength": 20000,
            "nullable": true
          },
          "target_path": {
            "title": "Target Path",
            "type": "string",
            "nullable": true
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlFeatureUpdate"
      },
      "TlFreeNumbers": {
        "properties": {
          "free": {
            "items": {
              "type": "integer"
            },
            "type": "array",
            "title": "Free"
          },
          "next": {
            "type": "integer",
            "title": "Next"
          }
        },
        "type": "object",
        "required": [
          "free",
          "next"
        ],
        "title": "TlFreeNumbers",
        "description": "Numbers that can be given to a new feature (of a scope) or scenario (of a feature)."
      },
      "TlGherkinValidateOut": {
        "properties": {
          "errors": {
            "items": {
              "$ref": "#/components/schemas/TlLineError"
            },
            "type": "array",
            "title": "Errors",
            "default": []
          }
        },
        "type": "object",
        "title": "TlGherkinValidateOut"
      },
      "TlGherkinValidateRequest": {
        "properties": {
          "steps": {
            "type": "string",
            "title": "Steps"
          },
          "kind": {
            "$ref": "#/components/schemas/TlScenarioKind",
            "default": "scenario"
          },
          "examples": {
            "$ref": "#/components/schemas/TlExamples",
            "nullable": true
          },
          "background": {
            "type": "boolean",
            "title": "Background",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "steps"
        ],
        "title": "TlGherkinValidateRequest"
      },
      "TlGitStatusOut": {
        "properties": {
          "configured": {
            "type": "boolean",
            "title": "Configured"
          },
          "last_main_sha": {
            "title": "Last Main Sha",
            "type": "string",
            "nullable": true
          },
          "last_run_at": {
            "title": "Last Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "last_error": {
            "title": "Last Error",
            "type": "string",
            "nullable": true
          },
          "last_summary": {
            "title": "Last Summary",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "configured"
        ],
        "title": "TlGitStatusOut"
      },
      "TlGitSyncSummaryOut": {
        "properties": {
          "prs_merged": {
            "type": "integer",
            "title": "Prs Merged"
          },
          "prs_closed": {
            "type": "integer",
            "title": "Prs Closed"
          },
          "files_imported": {
            "type": "integer",
            "title": "Files Imported"
          },
          "issues_opened": {
            "type": "integer",
            "title": "Issues Opened"
          },
          "steps_indexed": {
            "type": "boolean",
            "title": "Steps Indexed"
          },
          "head_sha": {
            "type": "string",
            "title": "Head Sha"
          },
          "full_resync": {
            "type": "boolean",
            "title": "Full Resync",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "prs_merged",
          "prs_closed",
          "files_imported",
          "issues_opened",
          "steps_indexed",
          "head_sha"
        ],
        "title": "TlGitSyncSummaryOut"
      },
      "TlHistoryItem": {
        "properties": {
          "kind": {
            "type": "string",
            "enum": [
              "event",
              "version"
            ],
            "title": "Kind"
          },
          "at": {
            "type": "string",
            "format": "date-time",
            "title": "At"
          },
          "actor": {
            "title": "Actor",
            "type": "string",
            "nullable": true
          },
          "action": {
            "title": "Action",
            "type": "string",
            "nullable": true
          },
          "detail": {
            "title": "Detail",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "version_id": {
            "title": "Version Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "kind",
          "at"
        ],
        "title": "TlHistoryItem"
      },
      "TlImportGitRequest": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "url": {
            "type": "string",
            "maxLength": 2000,
            "title": "Url"
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "lock_version",
          "url"
        ],
        "title": "TlImportGitRequest"
      },
      "TlImportGitResult": {
        "properties": {
          "feature": {
            "$ref": "#/components/schemas/TlFeatureDetail"
          },
          "ignored_tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Ignored Tags",
            "default": []
          },
          "replaced": {
            "type": "integer",
            "title": "Replaced",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "feature"
        ],
        "title": "TlImportGitResult"
      },
      "TlImportPreview": {
        "properties": {
          "title": {
            "type": "string",
            "title": "Title"
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "nullable": true
          },
          "scenarios": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Scenarios",
            "default": []
          },
          "ignored_tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Ignored Tags",
            "default": []
          },
          "has_header": {
            "type": "boolean",
            "title": "Has Header",
            "default": false
          },
          "source_path": {
            "title": "Source Path",
            "type": "string",
            "nullable": true
          },
          "existing_feature": {
            "$ref": "#/components/schemas/TlExistingFeatureRef",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "title"
        ],
        "title": "TlImportPreview"
      },
      "TlImportPreviewRequest": {
        "properties": {
          "source": {
            "type": "string",
            "enum": [
              "upload",
              "git"
            ],
            "title": "Source"
          },
          "filename": {
            "title": "Filename",
            "type": "string",
            "maxLength": 255,
            "nullable": true
          },
          "content": {
            "title": "Content",
            "type": "string",
            "maxLength": 1048576,
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "maxLength": 2000,
            "nullable": true
          },
          "scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scope Id"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "source",
          "scope_id",
          "actor_email"
        ],
        "title": "TlImportPreviewRequest"
      },
      "TlImportanceCount": {
        "properties": {
          "total": {
            "type": "integer",
            "title": "Total",
            "default": 0
          },
          "covered_green": {
            "type": "integer",
            "title": "Covered Green",
            "default": 0
          }
        },
        "type": "object",
        "title": "TlImportanceCount"
      },
      "TlInitiativeSummary": {
        "properties": {
          "initiative": {
            "type": "string",
            "title": "Initiative"
          },
          "brd_count": {
            "type": "integer",
            "title": "Brd Count"
          },
          "srs_count": {
            "type": "integer",
            "title": "Srs Count"
          },
          "readiness": {
            "title": "Readiness",
            "type": "number",
            "nullable": true
          },
          "covered": {
            "type": "integer",
            "title": "Covered",
            "default": 0
          },
          "must_total": {
            "type": "integer",
            "title": "Must Total",
            "default": 0
          }
        },
        "type": "object",
        "required": [
          "initiative",
          "brd_count",
          "srs_count"
        ],
        "title": "TlInitiativeSummary"
      },
      "TlIssueActor": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlIssueActor"
      },
      "TlIssueKind": {
        "type": "string",
        "enum": [
          "structural_change",
          "new_scenario_from_git",
          "file_deleted",
          "unknown_feature_code",
          "unmanaged_file",
          "missing_header",
          "parse_error",
          "pr_closed_unmerged",
          "pr_creation_failed",
          "jira_creation_failed"
        ],
        "title": "TlIssueKind"
      },
      "TlIssueOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "feature_id": {
            "title": "Feature Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "revision_id": {
            "title": "Revision Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "kind": {
            "$ref": "#/components/schemas/TlIssueKind"
          },
          "status": {
            "$ref": "#/components/schemas/TlIssueStatus"
          },
          "path": {
            "title": "Path",
            "type": "string",
            "nullable": true
          },
          "commit_sha": {
            "title": "Commit Sha",
            "type": "string",
            "nullable": true
          },
          "detail": {
            "additionalProperties": true,
            "type": "object",
            "title": "Detail",
            "default": {}
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_by": {
            "title": "Updated By",
            "type": "string",
            "nullable": true
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "feature_code": {
            "title": "Feature Code",
            "type": "string",
            "nullable": true
          },
          "feature_title": {
            "title": "Feature Title",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "kind",
          "status",
          "created_at",
          "updated_at"
        ],
        "title": "TlIssueOut"
      },
      "TlIssueStatus": {
        "type": "string",
        "enum": [
          "open",
          "acknowledged",
          "resolved"
        ],
        "title": "TlIssueStatus"
      },
      "TlIssueUpdate": {
        "properties": {
          "status": {
            "type": "string",
            "enum": [
              "acknowledged",
              "resolved"
            ],
            "title": "Status"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "status",
          "actor_email"
        ],
        "title": "TlIssueUpdate"
      },
      "TlJiraActorRequest": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "epic_key": {
            "title": "Epic Key",
            "type": "string",
            "maxLength": 32,
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlJiraActorRequest"
      },
      "TlJiraDeleteResult": {
        "properties": {
          "key": {
            "type": "string",
            "title": "Key"
          },
          "status": {
            "type": "string",
            "enum": [
              "deleted",
              "failed"
            ],
            "title": "Status"
          },
          "reason": {
            "title": "Reason",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "key",
          "status"
        ],
        "title": "TlJiraDeleteResult"
      },
      "TlJiraHistoryRow": {
        "properties": {
          "revision_number": {
            "type": "integer",
            "title": "Revision Number"
          },
          "revision_status": {
            "$ref": "#/components/schemas/TlRevisionStatus"
          },
          "is_current": {
            "type": "boolean",
            "title": "Is Current"
          },
          "design": {
            "$ref": "#/components/schemas/TlJiraLink",
            "nullable": true
          },
          "impl": {
            "$ref": "#/components/schemas/TlJiraLink",
            "nullable": true
          },
          "qa_epic": {
            "$ref": "#/components/schemas/TlJiraLink",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "revision_number",
          "revision_status",
          "is_current"
        ],
        "title": "TlJiraHistoryRow",
        "description": "Jira tasks and epic used by one revision of a feature."
      },
      "TlJiraLink": {
        "properties": {
          "role": {
            "type": "string",
            "enum": [
              "design",
              "impl",
              "qa_epic",
              "product"
            ],
            "title": "Role"
          },
          "key": {
            "type": "string",
            "title": "Key"
          },
          "summary": {
            "title": "Summary",
            "type": "string",
            "nullable": true
          },
          "status": {
            "title": "Status",
            "type": "string",
            "nullable": true
          },
          "category": {
            "title": "Category",
            "type": "string",
            "enum": [
              "new",
              "indeterminate",
              "done"
            ],
            "nullable": true
          },
          "url": {
            "title": "Url",
            "type": "string",
            "nullable": true
          },
          "verified": {
            "type": "boolean",
            "title": "Verified",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "role",
          "key"
        ],
        "title": "TlJiraLink"
      },
      "TlLineError": {
        "properties": {
          "line": {
            "type": "integer",
            "title": "Line"
          },
          "message": {
            "type": "string",
            "title": "Message"
          }
        },
        "type": "object",
        "required": [
          "line",
          "message"
        ],
        "title": "TlLineError"
      },
      "TlLinkSuggestion": {
        "properties": {
          "srs_id": {
            "type": "string",
            "format": "uuid",
            "title": "Srs Id"
          },
          "srs_code": {
            "type": "string",
            "title": "Srs Code"
          },
          "brd_id": {
            "type": "string",
            "format": "uuid",
            "title": "Brd Id"
          },
          "brd_code": {
            "type": "string",
            "title": "Brd Code"
          }
        },
        "type": "object",
        "required": [
          "srs_id",
          "srs_code",
          "brd_id",
          "brd_code"
        ],
        "title": "TlLinkSuggestion"
      },
      "TlMigrationActor": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlMigrationActor"
      },
      "TlMigrationItemOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "page_id": {
            "title": "Page Id",
            "type": "string",
            "nullable": true
          },
          "page_title": {
            "title": "Page Title",
            "type": "string",
            "nullable": true
          },
          "page_url": {
            "title": "Page Url",
            "type": "string",
            "nullable": true
          },
          "file_path": {
            "title": "File Path",
            "type": "string",
            "nullable": true
          },
          "scope_code": {
            "type": "string",
            "title": "Scope Code"
          },
          "number": {
            "title": "Number",
            "type": "integer",
            "nullable": true
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "status": {
            "$ref": "#/components/schemas/TlFeatureStatus"
          },
          "decision": {
            "type": "string",
            "title": "Decision"
          },
          "problems": {
            "items": {
              "$ref": "#/components/schemas/TlMigrationProblem"
            },
            "type": "array",
            "title": "Problems",
            "default": []
          },
          "proposal": {
            "additionalProperties": true,
            "type": "object",
            "title": "Proposal",
            "default": {}
          },
          "overrides": {
            "additionalProperties": true,
            "type": "object",
            "title": "Overrides",
            "default": {}
          },
          "effective": {
            "additionalProperties": true,
            "type": "object",
            "title": "Effective",
            "default": {}
          },
          "feature_id": {
            "title": "Feature Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "executed_at": {
            "title": "Executed At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "scope_code",
          "title",
          "status",
          "decision"
        ],
        "title": "TlMigrationItemOut"
      },
      "TlMigrationItemPatch": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "decision": {
            "title": "Decision",
            "type": "string",
            "enum": [
              "pending",
              "confirmed",
              "excluded"
            ],
            "nullable": true
          },
          "overrides": {
            "title": "Overrides",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlMigrationItemPatch"
      },
      "TlMigrationProblem": {
        "properties": {
          "code": {
            "type": "string",
            "title": "Code"
          },
          "message": {
            "type": "string",
            "title": "Message"
          }
        },
        "type": "object",
        "required": [
          "code",
          "message"
        ],
        "title": "TlMigrationProblem"
      },
      "TlMigrationScopeOut": {
        "properties": {
          "scope_code": {
            "type": "string",
            "title": "Scope Code"
          },
          "items": {
            "type": "integer",
            "title": "Items",
            "default": 0
          },
          "pending": {
            "type": "integer",
            "title": "Pending",
            "default": 0
          },
          "confirmed": {
            "type": "integer",
            "title": "Confirmed",
            "default": 0
          },
          "excluded": {
            "type": "integer",
            "title": "Excluded",
            "default": 0
          },
          "executed": {
            "type": "integer",
            "title": "Executed",
            "default": 0
          },
          "with_problems": {
            "type": "integer",
            "title": "With Problems",
            "default": 0
          },
          "executed_at": {
            "title": "Executed At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "pr_number": {
            "title": "Pr Number",
            "type": "integer",
            "nullable": true
          },
          "pr_url": {
            "title": "Pr Url",
            "type": "string",
            "nullable": true
          },
          "pr_state": {
            "title": "Pr State",
            "type": "string",
            "nullable": true
          },
          "pr_error": {
            "title": "Pr Error",
            "type": "string",
            "nullable": true
          },
          "confluence_errors": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Confluence Errors",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "scope_code"
        ],
        "title": "TlMigrationScopeOut"
      },
      "TlMigrationSummary": {
        "properties": {
          "status": {
            "type": "string",
            "title": "Status"
          },
          "analyzed_at": {
            "title": "Analyzed At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "error": {
            "title": "Error",
            "type": "string",
            "nullable": true
          },
          "confluence_write": {
            "type": "boolean",
            "title": "Confluence Write",
            "default": false
          },
          "scopes": {
            "items": {
              "$ref": "#/components/schemas/TlMigrationScopeOut"
            },
            "type": "array",
            "title": "Scopes",
            "default": []
          },
          "tags": {
            "items": {
              "$ref": "#/components/schemas/TlMigrationTagOut"
            },
            "type": "array",
            "title": "Tags",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "status"
        ],
        "title": "TlMigrationSummary"
      },
      "TlMigrationTagOut": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "occurrences": {
            "type": "integer",
            "title": "Occurrences"
          },
          "decision": {
            "type": "string",
            "title": "Decision"
          },
          "category": {
            "type": "boolean",
            "title": "Category",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "name",
          "occurrences",
          "decision"
        ],
        "title": "TlMigrationTagOut"
      },
      "TlMigrationTagPatch": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "decision": {
            "type": "string",
            "enum": [
              "keep",
              "drop"
            ],
            "title": "Decision"
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "decision"
        ],
        "title": "TlMigrationTagPatch"
      },
      "TlMoveItem": {
        "properties": {
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "old_code": {
            "type": "string",
            "title": "Old Code"
          },
          "new_code": {
            "type": "string",
            "title": "New Code"
          },
          "old_scope_code": {
            "type": "string",
            "title": "Old Scope Code"
          },
          "new_scope_code": {
            "type": "string",
            "title": "New Scope Code"
          }
        },
        "type": "object",
        "required": [
          "feature_id",
          "old_code",
          "new_code",
          "old_scope_code",
          "new_scope_code"
        ],
        "title": "TlMoveItem"
      },
      "TlMoveRequest": {
        "properties": {
          "feature_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "maxItems": 200,
            "minItems": 1,
            "title": "Feature Ids"
          },
          "target_scope_id": {
            "type": "string",
            "format": "uuid",
            "title": "Target Scope Id"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "feature_ids",
          "target_scope_id",
          "actor_email"
        ],
        "title": "TlMoveRequest",
        "description": "Move features to another scope; they take its code, number and scenario tags."
      },
      "TlMoveResult": {
        "properties": {
          "moved": {
            "items": {
              "$ref": "#/components/schemas/TlMoveItem"
            },
            "type": "array",
            "title": "Moved",
            "default": []
          },
          "skipped": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Skipped",
            "default": []
          },
          "alignment_error": {
            "title": "Alignment Error",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlMoveResult"
      },
      "TlNrtEnvResult": {
        "properties": {
          "env": {
            "type": "string",
            "title": "Env"
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "run_id": {
            "type": "string",
            "format": "uuid",
            "title": "Run Id"
          },
          "run_at": {
            "title": "Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "origin": {
            "title": "Origin",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "env",
          "status",
          "run_id"
        ],
        "title": "TlNrtEnvResult"
      },
      "TlNrtRunLink": {
        "properties": {
          "execution_id": {
            "type": "string",
            "format": "uuid",
            "title": "Execution Id"
          },
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "feature_code": {
            "type": "string",
            "title": "Feature Code"
          },
          "scenario_tag": {
            "type": "string",
            "title": "Scenario Tag"
          }
        },
        "type": "object",
        "required": [
          "execution_id",
          "feature_id",
          "feature_code",
          "scenario_tag"
        ],
        "title": "TlNrtRunLink"
      },
      "TlPathCheck": {
        "properties": {
          "exists_on_base": {
            "type": "boolean",
            "title": "Exists On Base"
          },
          "outside_scope": {
            "type": "boolean",
            "title": "Outside Scope",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "exists_on_base"
        ],
        "title": "TlPathCheck"
      },
      "TlPolarity": {
        "type": "string",
        "enum": [
          "positivo",
          "negativo"
        ],
        "title": "TlPolarity"
      },
      "TlPrRequest": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlPrRequest"
      },
      "TlPreviewError": {
        "properties": {
          "scenario_tag": {
            "title": "Scenario Tag",
            "type": "string",
            "nullable": true
          },
          "line": {
            "type": "integer",
            "title": "Line"
          },
          "message": {
            "type": "string",
            "title": "Message"
          }
        },
        "type": "object",
        "required": [
          "line",
          "message"
        ],
        "title": "TlPreviewError"
      },
      "TlPreviewOut": {
        "properties": {
          "file": {
            "type": "string",
            "title": "File"
          },
          "errors": {
            "items": {
              "$ref": "#/components/schemas/TlPreviewError"
            },
            "type": "array",
            "title": "Errors",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "file"
        ],
        "title": "TlPreviewOut"
      },
      "TlRadarFinding": {
        "properties": {
          "kind": {
            "type": "string",
            "title": "Kind"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "requirement_id": {
            "title": "Requirement Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "message": {
            "type": "string",
            "title": "Message"
          }
        },
        "type": "object",
        "required": [
          "kind",
          "code",
          "message"
        ],
        "title": "TlRadarFinding"
      },
      "TlRebaseApply": {
        "properties": {
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "choices": {
            "additionalProperties": {
              "type": "string",
              "enum": [
                "git",
                "draft"
              ]
            },
            "type": "object",
            "title": "Choices",
            "default": {}
          }
        },
        "type": "object",
        "required": [
          "lock_version",
          "actor_email"
        ],
        "title": "TlRebaseApply"
      },
      "TlRebaseField": {
        "properties": {
          "field": {
            "type": "string",
            "enum": [
              "title",
              "description",
              "background"
            ],
            "title": "Field"
          },
          "base": {
            "title": "Base",
            "type": "string",
            "nullable": true
          },
          "git": {
            "title": "Git",
            "type": "string",
            "nullable": true
          },
          "draft": {
            "title": "Draft",
            "type": "string",
            "nullable": true
          },
          "conflict": {
            "type": "boolean",
            "title": "Conflict",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "field"
        ],
        "title": "TlRebaseField"
      },
      "TlRebaseScenario": {
        "properties": {
          "scenario_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scenario Id"
          },
          "tag": {
            "type": "string",
            "title": "Tag"
          },
          "base": {
            "$ref": "#/components/schemas/TlScenarioContentOut",
            "nullable": true
          },
          "git": {
            "$ref": "#/components/schemas/TlScenarioContentOut",
            "nullable": true
          },
          "draft": {
            "$ref": "#/components/schemas/TlScenarioContentOut",
            "nullable": true
          },
          "conflict": {
            "type": "boolean",
            "title": "Conflict",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "scenario_id",
          "tag"
        ],
        "title": "TlRebaseScenario"
      },
      "TlRebaseView": {
        "properties": {
          "revision_id": {
            "type": "string",
            "format": "uuid",
            "title": "Revision Id"
          },
          "base_revision_id": {
            "title": "Base Revision Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "published_revision_id": {
            "title": "Published Revision Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "metadata": {
            "items": {
              "$ref": "#/components/schemas/TlRebaseField"
            },
            "type": "array",
            "title": "Metadata",
            "default": []
          },
          "scenarios": {
            "items": {
              "$ref": "#/components/schemas/TlRebaseScenario"
            },
            "type": "array",
            "title": "Scenarios",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "revision_id",
          "lock_version"
        ],
        "title": "TlRebaseView"
      },
      "TlRequirementCreate": {
        "properties": {
          "kind": {
            "type": "string",
            "enum": [
              "brd",
              "srs"
            ],
            "title": "Kind"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "type": "string",
            "title": "Description",
            "default": ""
          },
          "notes": {
            "type": "string",
            "title": "Notes",
            "default": ""
          },
          "importance": {
            "type": "string",
            "enum": [
              "must",
              "should",
              "could",
              "wont"
            ],
            "title": "Importance",
            "default": "should"
          },
          "req_type": {
            "title": "Req Type",
            "type": "string",
            "enum": [
              "F",
              "NF"
            ],
            "nullable": true
          },
          "jira_issue": {
            "title": "Jira Issue",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "kind",
          "code",
          "title"
        ],
        "title": "TlRequirementCreate"
      },
      "TlRequirementLinkSet": {
        "properties": {
          "ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Ids"
          }
        },
        "type": "object",
        "required": [
          "ids"
        ],
        "title": "TlRequirementLinkSet"
      },
      "TlRequirementOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "document_id": {
            "title": "Document Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "kind": {
            "type": "string",
            "enum": [
              "brd",
              "srs"
            ],
            "title": "Kind"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "initiative": {
            "title": "Initiative",
            "type": "string",
            "nullable": true
          },
          "doc_ref": {
            "title": "Doc Ref",
            "type": "string",
            "nullable": true
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "type": "string",
            "title": "Description"
          },
          "notes": {
            "type": "string",
            "title": "Notes"
          },
          "importance": {
            "type": "string",
            "enum": [
              "must",
              "should",
              "could",
              "wont"
            ],
            "title": "Importance"
          },
          "req_type": {
            "title": "Req Type",
            "type": "string",
            "nullable": true
          },
          "jira_issue": {
            "title": "Jira Issue",
            "type": "string",
            "nullable": true
          },
          "origin": {
            "type": "string",
            "enum": [
              "document",
              "manual"
            ],
            "title": "Origin"
          },
          "doc_state": {
            "title": "Doc State",
            "type": "string",
            "enum": [
              "in_sync",
              "changed",
              "missing_in_document"
            ],
            "nullable": true
          },
          "testable": {
            "type": "boolean",
            "title": "Testable"
          },
          "waiver_reason": {
            "title": "Waiver Reason",
            "type": "string",
            "nullable": true
          },
          "review_needed": {
            "type": "boolean",
            "title": "Review Needed"
          },
          "nonstandard_code": {
            "type": "boolean",
            "title": "Nonstandard Code",
            "default": false
          },
          "brd_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Brd Ids",
            "default": []
          },
          "srs_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Srs Ids",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object_id",
          "kind",
          "code",
          "title",
          "description",
          "notes",
          "importance",
          "origin",
          "testable",
          "review_needed"
        ],
        "title": "TlRequirementOut"
      },
      "TlRequirementUpdate": {
        "properties": {
          "code": {
            "title": "Code",
            "type": "string",
            "nullable": true
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "notes": {
            "title": "Notes",
            "type": "string",
            "nullable": true
          },
          "importance": {
            "title": "Importance",
            "type": "string",
            "enum": [
              "must",
              "should",
              "could",
              "wont"
            ],
            "nullable": true
          },
          "req_type": {
            "title": "Req Type",
            "type": "string",
            "enum": [
              "F",
              "NF"
            ],
            "nullable": true
          },
          "jira_issue": {
            "title": "Jira Issue",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlRequirementUpdate"
      },
      "TlRestoreHeaderOut": {
        "properties": {
          "pr_url": {
            "title": "Pr Url",
            "type": "string",
            "nullable": true
          },
          "pr_error": {
            "title": "Pr Error",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlRestoreHeaderOut"
      },
      "TlRevisionOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "number": {
            "type": "integer",
            "title": "Number"
          },
          "status": {
            "$ref": "#/components/schemas/TlRevisionStatus"
          },
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "background_steps": {
            "title": "Background Steps",
            "type": "string",
            "nullable": true
          },
          "requirements_url": {
            "title": "Requirements Url",
            "type": "string",
            "nullable": true
          },
          "product_issue_key": {
            "title": "Product Issue Key",
            "type": "string",
            "nullable": true
          },
          "reverse_engineering": {
            "type": "boolean",
            "title": "Reverse Engineering",
            "default": false
          },
          "design_estimate_days": {
            "title": "Design Estimate Days",
            "type": "string",
            "pattern": "^(?!^[-+.]*$)[+-]?0*\\d*\\.?\\d*$",
            "nullable": true
          },
          "impl_estimate_days": {
            "title": "Impl Estimate Days",
            "type": "string",
            "pattern": "^(?!^[-+.]*$)[+-]?0*\\d*\\.?\\d*$",
            "nullable": true
          },
          "created_by": {
            "type": "string",
            "title": "Created By"
          },
          "approved_by": {
            "title": "Approved By",
            "type": "string",
            "nullable": true
          },
          "approved_at": {
            "title": "Approved At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "origin": {
            "type": "string",
            "title": "Origin",
            "default": "hub"
          },
          "pr_number": {
            "title": "Pr Number",
            "type": "integer",
            "nullable": true
          },
          "pr_url": {
            "title": "Pr Url",
            "type": "string",
            "nullable": true
          },
          "pr_state": {
            "title": "Pr State",
            "type": "string",
            "enum": [
              "open",
              "merged",
              "closed"
            ],
            "nullable": true
          },
          "pr_error": {
            "title": "Pr Error",
            "type": "string",
            "nullable": true
          },
          "work_branch": {
            "title": "Work Branch",
            "type": "string",
            "nullable": true
          },
          "base_stale": {
            "type": "boolean",
            "title": "Base Stale",
            "default": false
          },
          "merged_commit_sha": {
            "title": "Merged Commit Sha",
            "type": "string",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "scenarios": {
            "items": {
              "$ref": "#/components/schemas/TlScenarioOut"
            },
            "type": "array",
            "title": "Scenarios",
            "default": []
          },
          "background_errors": {
            "items": {
              "$ref": "#/components/schemas/TlLineError"
            },
            "type": "array",
            "title": "Background Errors",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "number",
          "status",
          "lock_version",
          "title",
          "created_by",
          "created_at",
          "updated_at"
        ],
        "title": "TlRevisionOut"
      },
      "TlRevisionStatus": {
        "type": "string",
        "enum": [
          "draft",
          "in_review",
          "approved",
          "merged",
          "superseded"
        ],
        "title": "TlRevisionStatus"
      },
      "TlRevisionUpdate": {
        "properties": {
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "description": {
            "title": "Description",
            "type": "string",
            "nullable": true
          },
          "background_steps": {
            "title": "Background Steps",
            "type": "string",
            "nullable": true
          },
          "requirements_url": {
            "title": "Requirements Url",
            "type": "string",
            "maxLength": 1024,
            "nullable": true
          },
          "product_issue_key": {
            "title": "Product Issue Key",
            "type": "string",
            "nullable": true
          },
          "reverse_engineering": {
            "title": "Reverse Engineering",
            "type": "boolean",
            "nullable": true
          },
          "design_estimate_days": {
            "anyOf": [
              {
                "type": "number",
                "minimum": 0.0
              },
              {
                "type": "string",
                "pattern": "^(?!^[-+.]*$)[+-]?0*(?:\\d{0,4}|(?=[\\d.]{1,6}0*$)\\d{0,4}\\.\\d{0,1}0*$)"
              },
              {
                "type": "null"
              }
            ],
            "title": "Design Estimate Days"
          },
          "impl_estimate_days": {
            "anyOf": [
              {
                "type": "number",
                "minimum": 0.0
              },
              {
                "type": "string",
                "pattern": "^(?!^[-+.]*$)[+-]?0*(?:\\d{0,4}|(?=[\\d.]{1,6}0*$)\\d{0,4}\\.\\d{0,1}0*$)"
              },
              {
                "type": "null"
              }
            ],
            "title": "Impl Estimate Days"
          }
        },
        "type": "object",
        "required": [
          "lock_version",
          "actor_email"
        ],
        "title": "TlRevisionUpdate"
      },
      "TlScenarioContentOut": {
        "properties": {
          "position": {
            "type": "integer",
            "title": "Position"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "kind": {
            "$ref": "#/components/schemas/TlScenarioKind"
          },
          "polarity": {
            "$ref": "#/components/schemas/TlPolarity"
          },
          "extra_tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Extra Tags",
            "default": []
          },
          "steps": {
            "type": "string",
            "title": "Steps"
          },
          "examples": {
            "title": "Examples",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "detail_link": {
            "title": "Detail Link",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "position",
          "title",
          "kind",
          "polarity",
          "steps"
        ],
        "title": "TlScenarioContentOut"
      },
      "TlScenarioCreate": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "kind": {
            "$ref": "#/components/schemas/TlScenarioKind",
            "default": "scenario"
          },
          "polarity": {
            "$ref": "#/components/schemas/TlPolarity",
            "default": "positivo"
          },
          "number": {
            "title": "Number",
            "type": "integer",
            "minimum": 1.0,
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "title"
        ],
        "title": "TlScenarioCreate"
      },
      "TlScenarioKind": {
        "type": "string",
        "enum": [
          "scenario",
          "outline"
        ],
        "title": "TlScenarioKind"
      },
      "TlScenarioNrt": {
        "properties": {
          "scenario_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scenario Id"
          },
          "number": {
            "type": "integer",
            "title": "Number"
          },
          "tag": {
            "type": "string",
            "title": "Tag"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "envs": {
            "items": {
              "$ref": "#/components/schemas/TlNrtEnvResult"
            },
            "type": "array",
            "title": "Envs",
            "default": []
          },
          "pass_rate": {
            "title": "Pass Rate",
            "type": "number",
            "nullable": true
          },
          "runs": {
            "type": "integer",
            "title": "Runs",
            "default": 0
          },
          "flaky": {
            "type": "boolean",
            "title": "Flaky",
            "default": false
          },
          "last_run_at": {
            "title": "Last Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "scenario_id",
          "number",
          "tag",
          "title"
        ],
        "title": "TlScenarioNrt"
      },
      "TlScenarioOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "number": {
            "type": "integer",
            "title": "Number"
          },
          "tag": {
            "type": "string",
            "title": "Tag"
          },
          "position": {
            "type": "integer",
            "title": "Position"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "kind": {
            "$ref": "#/components/schemas/TlScenarioKind"
          },
          "polarity": {
            "$ref": "#/components/schemas/TlPolarity"
          },
          "extra_tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Extra Tags",
            "default": []
          },
          "steps": {
            "type": "string",
            "title": "Steps"
          },
          "examples": {
            "title": "Examples",
            "additionalProperties": true,
            "type": "object",
            "nullable": true
          },
          "detail_link": {
            "title": "Detail Link",
            "type": "string",
            "nullable": true
          },
          "errors": {
            "items": {
              "$ref": "#/components/schemas/TlLineError"
            },
            "type": "array",
            "title": "Errors",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "number",
          "tag",
          "position",
          "title",
          "kind",
          "polarity",
          "steps"
        ],
        "title": "TlScenarioOut"
      },
      "TlScenarioUpdate": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "lock_version": {
            "type": "integer",
            "title": "Lock Version"
          },
          "title": {
            "title": "Title",
            "type": "string",
            "nullable": true
          },
          "kind": {
            "$ref": "#/components/schemas/TlScenarioKind",
            "nullable": true
          },
          "polarity": {
            "$ref": "#/components/schemas/TlPolarity",
            "nullable": true
          },
          "extra_tags": {
            "title": "Extra Tags",
            "items": {
              "type": "string"
            },
            "type": "array",
            "nullable": true
          },
          "steps": {
            "title": "Steps",
            "type": "string",
            "nullable": true
          },
          "examples": {
            "$ref": "#/components/schemas/TlExamples",
            "nullable": true
          },
          "detail_link": {
            "title": "Detail Link",
            "type": "string",
            "maxLength": 1024,
            "nullable": true
          },
          "position": {
            "title": "Position",
            "type": "integer",
            "minimum": 1.0,
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "actor_email",
          "lock_version"
        ],
        "title": "TlScenarioUpdate"
      },
      "TlScopeCreate": {
        "properties": {
          "code": {
            "type": "string",
            "title": "Code"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "area": {
            "type": "string",
            "title": "Area"
          },
          "repo_folder": {
            "title": "Repo Folder",
            "type": "string",
            "nullable": true
          },
          "owner_team": {
            "title": "Owner Team",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_key": {
            "title": "Jira Qa Epic Key",
            "type": "string",
            "nullable": true
          },
          "jira_component": {
            "title": "Jira Component",
            "type": "string",
            "nullable": true
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "code",
          "name",
          "area"
        ],
        "title": "TlScopeCreate"
      },
      "TlScopeFolders": {
        "properties": {
          "root": {
            "title": "Root",
            "type": "string",
            "nullable": true
          },
          "folders": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Folders",
            "default": []
          },
          "available": {
            "type": "boolean",
            "title": "Available",
            "default": true
          }
        },
        "type": "object",
        "title": "TlScopeFolders",
        "description": "Subfolders of a scope's root folder holding feature files, relative to it (`\"\"` = the\nroot). `available` is false when the repository could not be read."
      },
      "TlScopeOrder": {
        "properties": {
          "scope_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "maxItems": 500,
            "minItems": 1,
            "title": "Scope Ids"
          }
        },
        "type": "object",
        "required": [
          "scope_ids"
        ],
        "title": "TlScopeOrder",
        "description": "The scopes of an area in the order their cards are shown."
      },
      "TlScopeOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "area": {
            "title": "Area",
            "type": "string",
            "nullable": true
          },
          "repo_folder": {
            "title": "Repo Folder",
            "type": "string",
            "nullable": true
          },
          "owner_team": {
            "title": "Owner Team",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_key": {
            "title": "Jira Qa Epic Key",
            "type": "string",
            "nullable": true
          },
          "jira_component": {
            "title": "Jira Component",
            "type": "string",
            "nullable": true
          },
          "test_object_id": {
            "title": "Test Object Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "nullable": true
          },
          "next_feature_number": {
            "type": "integer",
            "title": "Next Feature Number"
          },
          "position": {
            "title": "Position",
            "type": "integer",
            "nullable": true
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          },
          "alignment_error": {
            "title": "Alignment Error",
            "type": "string",
            "nullable": true
          },
          "feature_count": {
            "type": "integer",
            "title": "Feature Count",
            "default": 0
          },
          "status_counts": {
            "additionalProperties": {
              "type": "integer"
            },
            "type": "object",
            "title": "Status Counts",
            "default": {}
          },
          "running_count": {
            "type": "integer",
            "title": "Running Count",
            "default": 0
          },
          "nrt_pass_rate": {
            "title": "Nrt Pass Rate",
            "type": "number",
            "nullable": true
          },
          "deletable": {
            "type": "boolean",
            "title": "Deletable",
            "default": true
          }
        },
        "type": "object",
        "required": [
          "id",
          "code",
          "name",
          "next_feature_number",
          "created_at",
          "updated_at"
        ],
        "title": "TlScopeOut"
      },
      "TlScopeUpdate": {
        "properties": {
          "code": {
            "title": "Code",
            "type": "string",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "area": {
            "title": "Area",
            "type": "string",
            "nullable": true
          },
          "repo_folder": {
            "title": "Repo Folder",
            "type": "string",
            "nullable": true
          },
          "owner_team": {
            "title": "Owner Team",
            "type": "string",
            "nullable": true
          },
          "jira_qa_epic_key": {
            "title": "Jira Qa Epic Key",
            "type": "string",
            "nullable": true
          },
          "jira_component": {
            "title": "Jira Component",
            "type": "string",
            "nullable": true
          },
          "test_object": {
            "title": "Test Object",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlScopeUpdate"
      },
      "TlStepPhraseOut": {
        "properties": {
          "keyword": {
            "type": "string",
            "enum": [
              "given",
              "when",
              "then"
            ],
            "title": "Keyword"
          },
          "text": {
            "type": "string",
            "title": "Text"
          },
          "occurrences": {
            "type": "integer",
            "title": "Occurrences"
          },
          "implemented": {
            "type": "boolean",
            "title": "Implemented"
          }
        },
        "type": "object",
        "required": [
          "keyword",
          "text",
          "occurrences",
          "implemented"
        ],
        "title": "TlStepPhraseOut"
      },
      "TlSyncDiff": {
        "properties": {
          "added": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Added",
            "default": []
          },
          "changed": {
            "items": {
              "additionalProperties": true,
              "type": "object"
            },
            "type": "array",
            "title": "Changed",
            "default": []
          },
          "removed": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Removed",
            "default": []
          }
        },
        "type": "object",
        "title": "TlSyncDiff"
      },
      "TlSyncOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "document_id": {
            "title": "Document Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "actor": {
            "type": "string",
            "title": "Actor"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "acknowledged_at": {
            "title": "Acknowledged At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "diff": {
            "$ref": "#/components/schemas/TlSyncDiff"
          },
          "warnings": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Warnings",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object_id",
          "actor",
          "created_at",
          "diff"
        ],
        "title": "TlSyncOut"
      },
      "TlSyncRequest": {
        "properties": {
          "actor_email": {
            "title": "Actor Email",
            "type": "string",
            "nullable": true
          },
          "initiative": {
            "title": "Initiative",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlSyncRequest"
      },
      "TlTagCleanup": {
        "properties": {
          "rows": {
            "items": {
              "$ref": "#/components/schemas/TlTagCleanupRow"
            },
            "type": "array",
            "title": "Rows",
            "default": []
          },
          "proposed_test_type": {
            "title": "Proposed Test Type",
            "type": "string",
            "enum": [
              "integration",
              "e2e",
              "api"
            ],
            "nullable": true
          },
          "conflict": {
            "title": "Conflict",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlTagCleanup"
      },
      "TlTagCleanupApply": {
        "properties": {
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          }
        },
        "type": "object",
        "required": [
          "actor_email"
        ],
        "title": "TlTagCleanupApply"
      },
      "TlTagCleanupRow": {
        "properties": {
          "scenario_tag": {
            "type": "string",
            "title": "Scenario Tag"
          },
          "tags": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Tags"
          }
        },
        "type": "object",
        "required": [
          "scenario_tag",
          "tags"
        ],
        "title": "TlTagCleanupRow",
        "description": "A scenario that carries test-type tags (they belong to the file)."
      },
      "TlTestObjectCreate": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          }
        },
        "type": "object",
        "required": [
          "name"
        ],
        "title": "TlTestObjectCreate",
        "description": "An empty traceability object, linked to scopes afterwards."
      },
      "TlTestObjectOut": {
        "properties": {
          "id": {
            "title": "Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "scope_count": {
            "type": "integer",
            "title": "Scope Count",
            "default": 0
          },
          "reference_env": {
            "title": "Reference Env",
            "type": "string",
            "nullable": true
          },
          "has_runs": {
            "type": "boolean",
            "title": "Has Runs",
            "default": false
          }
        },
        "type": "object",
        "required": [
          "name"
        ],
        "title": "TlTestObjectOut",
        "description": "A traceability object (`id` set) or a name only known from the test results or the Status\nPage (`id` None)."
      },
      "TlTestObjectPatch": {
        "properties": {
          "reference_env": {
            "title": "Reference Env",
            "type": "string",
            "nullable": true
          },
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "title": "TlTestObjectPatch",
        "description": "Only the fields sent are changed. A new `name` renames the object; if one with that name\nalready exists the two are merged."
      },
      "TlTraceCard": {
        "properties": {
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "initiatives": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Initiatives",
            "default": []
          },
          "brd_count": {
            "type": "integer",
            "title": "Brd Count"
          },
          "srs_count": {
            "type": "integer",
            "title": "Srs Count"
          },
          "readiness": {
            "title": "Readiness",
            "type": "number",
            "nullable": true
          },
          "by_importance": {
            "additionalProperties": {
              "$ref": "#/components/schemas/TlImportanceCount"
            },
            "type": "object",
            "title": "By Importance",
            "default": {}
          },
          "test_types": {
            "additionalProperties": {
              "type": "integer"
            },
            "type": "object",
            "title": "Test Types",
            "default": {}
          },
          "radar_count": {
            "type": "integer",
            "title": "Radar Count",
            "default": 0
          },
          "unacknowledged_sync": {
            "type": "boolean",
            "title": "Unacknowledged Sync",
            "default": false
          },
          "env": {
            "title": "Env",
            "type": "string",
            "nullable": true
          },
          "contributing_scopes": {
            "items": {
              "$ref": "#/components/schemas/TlContributingScope"
            },
            "type": "array",
            "title": "Contributing Scopes",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "test_object_id",
          "name",
          "brd_count",
          "srs_count"
        ],
        "title": "TlTraceCard",
        "description": "One card per test object."
      },
      "TlTraceDetail": {
        "properties": {
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "initiatives": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Initiatives",
            "default": []
          },
          "brd_count": {
            "type": "integer",
            "title": "Brd Count"
          },
          "srs_count": {
            "type": "integer",
            "title": "Srs Count"
          },
          "readiness": {
            "title": "Readiness",
            "type": "number",
            "nullable": true
          },
          "by_importance": {
            "additionalProperties": {
              "$ref": "#/components/schemas/TlImportanceCount"
            },
            "type": "object",
            "title": "By Importance",
            "default": {}
          },
          "test_types": {
            "additionalProperties": {
              "type": "integer"
            },
            "type": "object",
            "title": "Test Types",
            "default": {}
          },
          "radar_count": {
            "type": "integer",
            "title": "Radar Count",
            "default": 0
          },
          "unacknowledged_sync": {
            "type": "boolean",
            "title": "Unacknowledged Sync",
            "default": false
          },
          "env": {
            "title": "Env",
            "type": "string",
            "nullable": true
          },
          "contributing_scopes": {
            "items": {
              "$ref": "#/components/schemas/TlContributingScope"
            },
            "type": "array",
            "title": "Contributing Scopes",
            "default": []
          },
          "reference_env": {
            "title": "Reference Env",
            "type": "string",
            "nullable": true
          },
          "initiative_summaries": {
            "items": {
              "$ref": "#/components/schemas/TlInitiativeSummary"
            },
            "type": "array",
            "title": "Initiative Summaries",
            "default": []
          },
          "environments_available": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Environments Available",
            "default": []
          },
          "documents": {
            "items": {
              "$ref": "#/components/schemas/TlDocumentOut"
            },
            "type": "array",
            "title": "Documents",
            "default": []
          },
          "last_sync": {
            "$ref": "#/components/schemas/TlSyncOut",
            "nullable": true
          },
          "requirements": {
            "items": {
              "$ref": "#/components/schemas/TlTraceRequirement"
            },
            "type": "array",
            "title": "Requirements",
            "default": []
          },
          "radar": {
            "items": {
              "$ref": "#/components/schemas/TlRadarFinding"
            },
            "type": "array",
            "title": "Radar",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "test_object_id",
          "name",
          "brd_count",
          "srs_count"
        ],
        "title": "TlTraceDetail"
      },
      "TlTraceExternal": {
        "properties": {
          "name": {
            "title": "Name",
            "type": "string",
            "nullable": true
          },
          "status": {
            "type": "string",
            "title": "Status"
          },
          "run_id": {
            "title": "Run Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "run_at": {
            "title": "Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "status"
        ],
        "title": "TlTraceExternal"
      },
      "TlTraceRequirement": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "test_object_id": {
            "type": "string",
            "format": "uuid",
            "title": "Test Object Id"
          },
          "document_id": {
            "title": "Document Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "kind": {
            "type": "string",
            "enum": [
              "brd",
              "srs"
            ],
            "title": "Kind"
          },
          "code": {
            "type": "string",
            "title": "Code"
          },
          "initiative": {
            "title": "Initiative",
            "type": "string",
            "nullable": true
          },
          "doc_ref": {
            "title": "Doc Ref",
            "type": "string",
            "nullable": true
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "description": {
            "type": "string",
            "title": "Description"
          },
          "notes": {
            "type": "string",
            "title": "Notes"
          },
          "importance": {
            "type": "string",
            "enum": [
              "must",
              "should",
              "could",
              "wont"
            ],
            "title": "Importance"
          },
          "req_type": {
            "title": "Req Type",
            "type": "string",
            "nullable": true
          },
          "jira_issue": {
            "title": "Jira Issue",
            "type": "string",
            "nullable": true
          },
          "origin": {
            "type": "string",
            "enum": [
              "document",
              "manual"
            ],
            "title": "Origin"
          },
          "doc_state": {
            "title": "Doc State",
            "type": "string",
            "enum": [
              "in_sync",
              "changed",
              "missing_in_document"
            ],
            "nullable": true
          },
          "testable": {
            "type": "boolean",
            "title": "Testable"
          },
          "waiver_reason": {
            "title": "Waiver Reason",
            "type": "string",
            "nullable": true
          },
          "review_needed": {
            "type": "boolean",
            "title": "Review Needed"
          },
          "nonstandard_code": {
            "type": "boolean",
            "title": "Nonstandard Code",
            "default": false
          },
          "brd_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Brd Ids",
            "default": []
          },
          "srs_ids": {
            "items": {
              "type": "string",
              "format": "uuid"
            },
            "type": "array",
            "title": "Srs Ids",
            "default": []
          },
          "coverage": {
            "type": "string",
            "enum": [
              "none",
              "planned",
              "hollow",
              "covered"
            ],
            "title": "Coverage",
            "default": "none"
          },
          "env_states": {
            "additionalProperties": {
              "type": "string"
            },
            "type": "object",
            "title": "Env States",
            "default": {}
          },
          "test_types": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Test Types",
            "default": []
          },
          "scenarios": {
            "items": {
              "$ref": "#/components/schemas/TlTraceScenario"
            },
            "type": "array",
            "title": "Scenarios",
            "default": []
          },
          "result": {
            "$ref": "#/components/schemas/TlTraceResult"
          },
          "srs_covered": {
            "title": "Srs Covered",
            "type": "integer",
            "nullable": true
          },
          "srs_total": {
            "title": "Srs Total",
            "type": "integer",
            "nullable": true
          },
          "brd_codes": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Brd Codes",
            "default": []
          },
          "srs_codes": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Srs Codes",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "id",
          "test_object_id",
          "kind",
          "code",
          "title",
          "description",
          "notes",
          "importance",
          "origin",
          "testable",
          "review_needed",
          "result"
        ],
        "title": "TlTraceRequirement"
      },
      "TlTraceResult": {
        "properties": {
          "state": {
            "type": "string",
            "enum": [
              "green",
              "amber",
              "red",
              "grey"
            ],
            "title": "State"
          },
          "satisfaction": {
            "title": "Satisfaction",
            "type": "number",
            "nullable": true
          },
          "passed": {
            "type": "integer",
            "title": "Passed",
            "default": 0
          },
          "total": {
            "type": "integer",
            "title": "Total",
            "default": 0
          },
          "external": {
            "items": {
              "$ref": "#/components/schemas/TlTraceExternal"
            },
            "type": "array",
            "title": "External",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "state"
        ],
        "title": "TlTraceResult"
      },
      "TlTraceScenario": {
        "properties": {
          "scenario_id": {
            "type": "string",
            "format": "uuid",
            "title": "Scenario Id"
          },
          "scenario_tag": {
            "type": "string",
            "title": "Scenario Tag"
          },
          "title": {
            "type": "string",
            "title": "Title"
          },
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "feature_code": {
            "type": "string",
            "title": "Feature Code"
          },
          "feature_title": {
            "type": "string",
            "title": "Feature Title"
          },
          "feature_status": {
            "type": "string",
            "title": "Feature Status"
          },
          "test_type": {
            "title": "Test Type",
            "type": "string",
            "nullable": true
          },
          "status_tag": {
            "type": "string",
            "title": "Status Tag"
          },
          "flaky": {
            "type": "boolean",
            "title": "Flaky",
            "default": false
          },
          "published": {
            "type": "boolean",
            "title": "Published"
          },
          "result": {
            "title": "Result",
            "type": "string",
            "nullable": true
          },
          "run_id": {
            "title": "Run Id",
            "type": "string",
            "format": "uuid",
            "nullable": true
          },
          "run_at": {
            "title": "Run At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "allure_url": {
            "title": "Allure Url",
            "type": "string",
            "nullable": true
          },
          "via_srs": {
            "title": "Via Srs",
            "type": "string",
            "nullable": true
          },
          "scope_code": {
            "title": "Scope Code",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "scenario_id",
          "scenario_tag",
          "title",
          "feature_id",
          "feature_code",
          "feature_title",
          "feature_status",
          "status_tag",
          "published"
        ],
        "title": "TlTraceScenario"
      },
      "TlTransitionAction": {
        "type": "string",
        "enum": [
          "submit",
          "approve",
          "request_changes",
          "reopen",
          "withdraw_approval",
          "withdraw"
        ],
        "title": "TlTransitionAction"
      },
      "TlTransitionOut": {
        "properties": {
          "action": {
            "$ref": "#/components/schemas/TlTransitionAction"
          },
          "allowed": {
            "type": "boolean",
            "title": "Allowed"
          },
          "reasons": {
            "items": {
              "type": "string"
            },
            "type": "array",
            "title": "Reasons",
            "default": []
          }
        },
        "type": "object",
        "required": [
          "action",
          "allowed"
        ],
        "title": "TlTransitionOut"
      },
      "TlTransitionRequest": {
        "properties": {
          "action": {
            "$ref": "#/components/schemas/TlTransitionAction"
          },
          "actor_email": {
            "type": "string",
            "title": "Actor Email"
          },
          "note": {
            "title": "Note",
            "type": "string",
            "nullable": true
          },
          "branch_name": {
            "title": "Branch Name",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "action",
          "actor_email"
        ],
        "title": "TlTransitionRequest"
      },
      "TlVersionOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "feature_id": {
            "type": "string",
            "format": "uuid",
            "title": "Feature Id"
          },
          "revision_id": {
            "type": "string",
            "format": "uuid",
            "title": "Revision Id"
          },
          "origin": {
            "type": "string",
            "title": "Origin"
          },
          "snapshot": {
            "additionalProperties": true,
            "type": "object",
            "title": "Snapshot"
          },
          "commit_sha": {
            "title": "Commit Sha",
            "type": "string",
            "nullable": true
          },
          "actor": {
            "type": "string",
            "title": "Actor"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "feature_id",
          "revision_id",
          "origin",
          "snapshot",
          "actor",
          "created_at"
        ],
        "title": "TlVersionOut"
      },
      "TlWaive": {
        "properties": {
          "testable": {
            "type": "boolean",
            "title": "Testable"
          },
          "reason": {
            "title": "Reason",
            "type": "string",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "testable"
        ],
        "title": "TlWaive"
      },
      "TrendWeek": {
        "properties": {
          "week": {
            "type": "string",
            "title": "Week"
          },
          "label": {
            "type": "string",
            "title": "Label"
          },
          "created": {
            "type": "integer",
            "title": "Created"
          },
          "closed": {
            "type": "integer",
            "title": "Closed"
          }
        },
        "type": "object",
        "required": [
          "week",
          "label",
          "created",
          "closed"
        ],
        "title": "TrendWeek"
      },
      "TriggerTypeEnum": {
        "type": "string",
        "enum": [
          "MANUAL",
          "CRON",
          "CI_PIPELINE",
          "TAS",
          "QA_GATE"
        ],
        "title": "TriggerTypeEnum"
      },
      "TypeCount": {
        "properties": {
          "name": {
            "type": "string",
            "title": "Name"
          },
          "count": {
            "type": "integer",
            "title": "Count"
          },
          "phase": {
            "type": "string",
            "title": "Phase"
          }
        },
        "type": "object",
        "required": [
          "name",
          "count",
          "phase"
        ],
        "title": "TypeCount"
      },
      "UpdateNrtsObject": {
        "properties": {
          "test_suite": {
            "$ref": "#/components/schemas/TestSuiteOut",
            "nullable": true
          },
          "test_runs": {
            "title": "Test Runs",
            "items": {
              "$ref": "#/components/schemas/TestRunOut",
              "nullable": true
            },
            "type": "array",
            "nullable": true
          },
          "scenarios": {
            "title": "Scenarios",
            "items": {
              "$ref": "#/components/schemas/TestExecutionOut"
            },
            "type": "array",
            "nullable": true
          }
        },
        "type": "object",
        "title": "UpdateNrtsObject"
      },
      "UserListResponse": {
        "properties": {
          "items": {
            "items": {
              "$ref": "#/components/schemas/UserOut"
            },
            "type": "array",
            "title": "Items"
          }
        },
        "type": "object",
        "required": [
          "items"
        ],
        "title": "UserListResponse"
      },
      "UserOut": {
        "properties": {
          "id": {
            "type": "string",
            "format": "uuid",
            "title": "Id"
          },
          "email": {
            "type": "string",
            "title": "Email"
          },
          "name": {
            "type": "string",
            "title": "Name"
          },
          "role": {
            "type": "string",
            "title": "Role"
          },
          "is_active": {
            "type": "boolean",
            "title": "Is Active"
          },
          "created_at": {
            "type": "string",
            "format": "date-time",
            "title": "Created At"
          },
          "updated_at": {
            "type": "string",
            "format": "date-time",
            "title": "Updated At"
          }
        },
        "type": "object",
        "required": [
          "id",
          "email",
          "name",
          "role",
          "is_active",
          "created_at",
          "updated_at"
        ],
        "title": "UserOut"
      },
      "UserUpdate": {
        "properties": {
          "role": {
            "title": "Role",
            "type": "string",
            "nullable": true
          },
          "is_active": {
            "title": "Is Active",
            "type": "boolean",
            "nullable": true
          }
        },
        "type": "object",
        "title": "UserUpdate"
      },
      "ValidationError": {
        "properties": {
          "loc": {
            "items": {
              "anyOf": [
                {
                  "type": "string"
                },
                {
                  "type": "integer"
                }
              ]
            },
            "type": "array",
            "title": "Location"
          },
          "msg": {
            "type": "string",
            "title": "Message"
          },
          "type": {
            "type": "string",
            "title": "Error Type"
          },
          "input": {
            "title": "Input"
          },
          "ctx": {
            "type": "object",
            "title": "Context"
          }
        },
        "type": "object",
        "required": [
          "loc",
          "msg",
          "type"
        ],
        "title": "ValidationError"
      },
      "VersionOut": {
        "properties": {
          "product_key": {
            "type": "string",
            "title": "Product Key"
          },
          "env": {
            "type": "string",
            "enum": [
              "DEV",
              "UAT",
              "PROD"
            ],
            "title": "Env"
          },
          "version": {
            "type": "string",
            "title": "Version"
          },
          "read_status": {
            "type": "string",
            "title": "Read Status"
          },
          "error_detail": {
            "title": "Error Detail",
            "type": "string",
            "nullable": true
          },
          "checked_at": {
            "type": "string",
            "format": "date-time",
            "title": "Checked At"
          },
          "last_ok_at": {
            "title": "Last Ok At",
            "type": "string",
            "format": "date-time",
            "nullable": true
          },
          "version_since": {
            "title": "Version Since",
            "type": "string",
            "format": "date-time",
            "nullable": true
          }
        },
        "type": "object",
        "required": [
          "product_key",
          "env",
          "version",
          "read_status",
          "error_detail",
          "checked_at",
          "last_ok_at",
          "version_since"
        ],
        "title": "VersionOut",
        "description": "Last known version of an application in one environment (from ``sp_version_state``).\n\n``version`` is the last good read: it is kept when a later read fails, so callers\nshould also look at ``read_status`` and ``checked_at`` to judge how fresh it is."
      }
    }
  }
}
