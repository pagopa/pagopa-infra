{
  "openapi": "3.0.3",
  "info": {
    "title": "pagoPA POSGW - CI service API",
    "description": "API exposed to creditor institutions to integrate with the POS gateway flow",
    "version": "1.0.0"
  },
  "servers": [
    {
      "url": "https://${hostname}"
    }
  ],
  "tags": [
    {
      "name": "pagopa-pos-gateway-layer",
      "description": "APIs exposed by pagoPA POS Gateway layer for CI integration"
    }
  ],
  "externalDocs": {
    "url": "https://pagopa.atlassian.net/wiki/spaces/I/pages/2813689945/DR+PFM-1+-+Vista+Dinamica+delle+Componenti",
    "description": "Design review"
  },
  "security": [
    {
      "PagopaApiKeyAuth": []
    }
  ],
  "paths": {
    "/pos/sessions": {
      "post": {
        "security": [
          {
            "PagopaApiKeyAuth": []
          }
        ],
        "tags": [
          "pagopa-pos-gateway-layer"
        ],
        "summary": "Initialize POS gateway payment session",
        "description": "Create POS gateway payment session and optionally retrieving available POS terminals",
        "operationId": "ciInitSession",
        "parameters": [
          {
            "$ref": "#/components/parameters/CorrelationId"
          },
          {
            "$ref": "#/components/parameters/includeTerminals"
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/PosSessionRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Operation completed successfully",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PosSessionResponse"
                }
              }
            }
          },
          "400": {
            "description": "Formally invalid input",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 400,
                  "detail": "Bad Request"
                }
              }
            }
          },
          "401": {
            "description": "Unauthorized",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          },
          "404": {
            "description": "No result found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 404,
                  "detail": "Not Found"
                }
              }
            }
          },
          "500": {
            "description": "Internal server error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 500,
                  "detail": "Internal server error"
                }
              }
            }
          },
          "502": {
            "description": "Bad gateway",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 502,
                  "detail": "Bad Gateway"
                }
              }
            }
          },
          "504": {
            "description": "Gateway timeout",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 504,
                  "detail": "Gateway timeout"
                }
              }
            }
          }
        }
      }
    },
    "/pos/terminals": {
      "post": {
        "tags": [
          "pagopa-pos-gateway-layer"
        ],
        "summary": "Get the list of terminals available",
        "security": [
          {
            "PagopaApiKeyAuth": []
          }
        ],
        "description": "Get the list of terminals available for the specified CI",
        "operationId": "ciGetPosTerminalList",
        "parameters": [
          {
            "$ref": "#/components/parameters/CorrelationId"
          }
        ],
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/PosSessionRequest"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "Operation completed successfully",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PosResponse"
                }
              }
            }
          },
          "400": {
            "description": "Formally invalid input",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 400,
                  "detail": "Bad Request"
                }
              }
            }
          },
          "401": {
            "description": "Unauthorized"
          },
          "500": {
            "description": "Internal server error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 500,
                  "detail": "Internal server error"
                }
              }
            }
          },
          "502": {
            "description": "Bad gateway",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 502,
                  "detail": "Bad Gateway"
                }
              }
            }
          },
          "504": {
            "description": "Gateway timeout",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 504,
                  "detail": "Gateway timeout"
                }
              }
            }
          }
        }
      }
    }
  },
  "components": {
    "parameters": {
      "CorrelationId": {
        "name": "x-correlation-id",
        "in": "header",
        "required": true,
        "schema": {
          "type": "string",
          "format": "uuid"
        },
        "description": "Subsequent API call correlation field. This should be the same for all APIs invoked in a given user session to track each call and for troubleshooting"
      },
      "includeTerminals": {
        "name": "includeTerminals",
        "in": "query",
        "required": false,
        "description": "If true, get all the available terminals",
        "schema": {
          "type": "boolean"
        }
      }
    },
    "schemas": {
      "PosSessionRequest": {
        "type": "object",
        "description": "Request to inquiry for",
        "required": [
          "psp",
          "creditorInstitution"
        ],
        "properties": {
          "psp": {
            "$ref": "#/components/schemas/PspInfo"
          },
          "creditorInstitution": {
            "$ref": "#/components/schemas/CreditorInstitutionInfo"
          }
        }
      },
      "PspInfo": {
        "type": "object",
        "description": "PSP information",
        "required": [
          "id",
          "broker",
          "channel"
        ],
        "properties": {
          "id": {
            "$ref": "#/components/schemas/PspId"
          },
          "broker": {
            "$ref": "#/components/schemas/PspBrokerCode"
          },
          "channel": {
            "$ref": "#/components/schemas/PspChannel"
          }
        }
      },
      "CreditorInstitutionInfo": {
        "type": "object",
        "description": "CI information",
        "required": [
          "fiscalCode"
        ],
        "properties": {
          "fiscalCode": {
            "$ref": "#/components/schemas/CreditorInstitutionFiscalCode"
          },
          "logicalOffice": {
            "$ref": "#/components/schemas/LogicalOffice"
          },
          "workstation": {
            "$ref": "#/components/schemas/Workstation"
          }
        }
      },
      "PspId": {
        "type": "string",
        "example": "PSP_001",
        "description": "PSP unique identifier, assigned by PagoPA",
        "minLength": 1,
        "maxLength": 35
      },
      "PspBrokerCode": {
        "type": "string",
        "example": "INT_123",
        "description": "PSP broker unique identifier, assigned by PagoPA",
        "minLength": 1,
        "maxLength": 35
      },
      "PspChannel": {
        "type": "string",
        "example": "CANALE_POS",
        "description": "Channel identifier, identifies a payment service category and the medium through which the transaction is processed",
        "minLength": 1,
        "maxLength": 35
      },
      "CreditorInstitutionFiscalCode": {
        "type": "string",
        "minLength": 11,
        "maxLength": 11,
        "example": "80001230456",
        "description": "CI fiscal code"
      },
      "LogicalOffice": {
        "type": "string",
        "minLength": 1,
        "maxLength": 20,
        "example": "ANAGRAFE",
        "description": "Logical office id that want to initialize the payment"
      },
      "Workstation": {
        "type": "string",
        "minLength": 1,
        "maxLength": 20,
        "example": "SPORTELLO_02",
        "description": "Identifier of the workstation that want to initialize the payment"
      },
      "PosResponse": {
        "type": "object",
        "required": [
          "terminals"
        ],
        "properties": {
          "terminals": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/PosTerminal"
            },
            "minItems": 0
          }
        }
      },
      "PosSessionResponse": {
        "type": "object",
        "properties": {
          "terminals": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/PosTerminal"
            },
            "minItems": 0
          },
          "sessionId": {
            "$ref": "#/components/schemas/SessionId"
          }
        },
        "required": [
          "terminals",
          "sessionId"
        ]
      },
      "PosTerminal": {
        "type": "object",
        "required": [
          "id",
          "description",
          "status"
        ],
        "properties": {
          "id": {
            "$ref": "#/components/schemas/TerminalId"
          },
          "description": {
            "$ref": "#/components/schemas/PosTerminalDescription"
          },
          "status": {
            "$ref": "#/components/schemas/PosTerminalStatus"
          },
          "statusCode": {
            "$ref": "#/components/schemas/PosTerminalStatusCode"
          }
        }
      },
      "TerminalId": {
        "type": "string",
        "description": "the POS unique terminal identifier",
        "minLength": 8,
        "maxLength": 8,
        "example": "POS00001"
      },
      "SessionId": {
        "type": "string",
        "description": "unique identifier of the POS Gateway payment session",
        "format": "uuid"
      },
      "PosTerminalDescription": {
        "type": "string",
        "example": "POS Sportello 02 - Main",
        "description": "An human readable POS terminal description",
        "minLength": 1,
        "maxLength": 50
      },
      "PosTerminalStatus": {
        "type": "string",
        "description": "The POS terminal status",
        "enum": [
          "AVAILABLE",
          "UNAVAILABLE",
          "MAINTENANCE"
        ]
      },
      "PosTerminalStatusCode": {
        "type": "string",
        "description": "POS terminal status code related to POS status",
        "enum": [
          "S0001",
          "S0002",
          "S0003"
        ]
      },
      "ProblemJson": {
        "description": "Body definition for error responses containing failure details",
        "type": "object",
        "properties": {
          "type": {
            "type": "string",
            "format": "uri",
            "description": "An absolute URI that identifies the problem type. When dereferenced,\nit SHOULD provide human-readable documentation for the problem type\n(e.g., using HTML).",
            "default": "about:blank",
            "example": "https://example.com/problem/constraint-violation"
          },
          "title": {
            "type": "string",
            "description": "A short, summary of the problem type. Written in english and readable for engineers (usually not suited for non technical stakeholders and not localized); example: Service Unavailable"
          },
          "status": {
            "$ref": "#/components/schemas/HttpStatusCode"
          },
          "detail": {
            "type": "string",
            "description": "A human readable explanation specific to this occurrence of the\nproblem.",
            "example": "There was an error processing the request"
          },
          "instance": {
            "type": "string",
            "format": "uri",
            "description": "An absolute URI that identifies the specific occurrence of the problem. It may or may not yield further information if dereferenced."
          }
        }
      },
      "HttpStatusCode": {
        "type": "integer",
        "format": "int32",
        "description": "The HTTP status code generated by the origin server for this occurrence\nof the problem.",
        "minimum": 100,
        "maximum": 600,
        "exclusiveMaximum": true,
        "example": 200
      }
    },
    "securitySchemes": {
      "PagopaApiKeyAuth": {
        "type": "apiKey",
        "in": "header",
        "name": "Ocp-Apim-Subscription-Key",
        "description": "pagoPA platform subscription key, generated as per `Nuova connettività specs`"
      }
    }
  }
}
