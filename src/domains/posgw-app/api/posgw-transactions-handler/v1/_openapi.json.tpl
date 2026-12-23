{
  "openapi": "3.0.3",
  "info": {
    "title": "pagoPA posgw - transactions handler API",
    "description": "API exposed to POS gateway components to manage the POS payment transaction lifecycle",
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
      "description": "APIs exposed by pagoPA POS Gateway layer"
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
        "tags": [
          "pagopa-pos-gateway-layer"
        ],
        "summary": "Create a new POS gateway pagoPA payment session",
        "security": [
          {
            "PagopaApiKeyAuth": []
          }
        ],
        "description": "Create a new POS gateway pagoPA payment session",
        "operationId": "posGatewayPostPaymentSession",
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
          "429": {
            "description": "Too many requests",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                },
                "example": {
                  "status": 429,
                  "detail": "Too many requests"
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
        "description": "Subsequent API call correlation field. This should be the same for all APIs invoked in a given user session to track each call and for throubleshooting"
      }
    },
    "schemas": {
      "TerminalId": {
        "type": "string",
        "description": "the POS unique terminal identifier",
        "minLength": 8,
        "maxLength": 8
      },
      "SessionId": {
        "type": "string",
        "description": "unique identifier of the POS Gateway payment session",
        "format": "uuid"
      },
      "CreditorInstitutionFiscalCode": {
        "type": "string",
        "maxLength": 11,
        "minLength": 11,
        "example": "80001230456",
        "description": "CI fiscal code"
      },
      "LogicalOffice": {
        "minLength": 1,
        "maxLength": 20,
        "type": "string",
        "example": "ANAGRAFE",
        "description": "Logical office id that want to initialize the payment"
      },
      "Workstation": {
        "minLength": 1,
        "maxLength": 20,
        "type": "string",
        "example": "SPORTELLO_02",
        "description": "Identifier of the workstatio that want to initialize the payment"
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
      "PosSessionRequest": {
        "type": "object",
        "description": "Request to inquiry for",
        "required": [
          "psp",
          "creditorInstitution",
          "terminalIds"
        ],
        "properties": {
          "psp": {
            "$ref": "#/components/schemas/PspInfo"
          },
          "creditorInstitution": {
            "$ref": "#/components/schemas/CreditorInstitutionInfo"
          },
          "terminalIds": {
            "type": "array",
            "minItems": 0,
            "items": {
              "$ref": "#/components/schemas/TerminalId"
            }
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
      "PosSessionResponse": {
        "type": "object",
        "properties": {
          "sessionId": {
            "$ref": "#/components/schemas/SessionId"
          }
        },
        "required": [
          "sessionId"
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
            "description": "A short, summary of the problem type. Written in english and readable\nfor engineers (usually not suited for non technical stakeholders and\nnot localized); example: Service Unavailable"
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
            "description": "An absolute URI that identifies the specific occurrence of the problem.\nIt may or may not yield further information if dereferenced."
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
