{
  "openapi": "3.0.0",
  "info": {
    "description": "Node API to support eCommerce transactions",
    "version": "1.0.0",
    "title": "Node-for-eCommerce ${service}",
    "license": {
      "name": "Apache 2.0",
      "url": "http://www.apache.org/licenses/LICENSE-2.0.html"
    }
  },
  "tags": [
    {
      "name": "eCommerce",
      "description": "Services exposed by eCommerce"
    },
    {
      "name": "Nodo",
      "description": "Services exposed by Nodo dei Pagamenti"
    }
  ],
  "servers": [
    {
      "url": "http://${host}"
    }
  ],
  "paths": {
    "/checkPosition": {
      "post": {
        "tags": [
          "Nodo"
        ],
        "summary": "checkPosition",
        "description": "Allows the eCommerce system to check positions",
        "operationId": "checkPosition",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": {
                "$ref": "#/components/schemas/CheckPosition"
              }
            }
          }
        },
        "responses": {
          "200": {
            "description": "successful operation",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/CheckPositionResponse"
                }
              }
            }
          },
          "400": {
            "description": "Bad Request",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/Error"
                }
              }
            }
          },
          "404": {
            "description": "Not found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/Error"
                }
              }
            }
          },
          "408": {
            "description": "Request Timeout",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/Error"
                }
              }
            }
          },
          "422": {
            "description": "Unprocessable entry",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/Error"
                }
              }
            }
          }
        }
      }
    },
    "/paymentstatus": {
      "get": {
        "tags": [
          "Nodo"
        ],
        "summary": "paymentStatus",
        "description": "Get payment status by token",
        "operationId": "paymentStatus",
        "parameters": [
          {
            "name": "paymenttoken",
            "in": "query",
            "required": true,
            "schema": {
              "type": "string"
            }
          },
          {
            "name": "daysToGoBack",
            "in": "query",
            "required": false,
            "schema": {
              "type": "integer",
              "maximum": 89
            }
          }
        ],
        "responses": {
          "403": {
            "description": "Forbidden"
          },
          "200": {
            "description": "OK",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/PaymentDataResponse"
                }
              }
            }
          },
          "404": {
            "description": "Not Found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          },
          "400": {
            "description": "Bad Request",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          },
          "401": {
            "description": "Unauthorized"
          },
          "500": {
            "description": "Service unavailable",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          }
        },
        "security": [
          {
            "ApiKey": []
          }
        ]
      }
    }
  },
  "components": {
    "schemas": {
      "CheckPosition": {
        "type": "object",
        "required": [
          "positionslist"
        ],
        "properties": {
          "positionslist": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/listelement"
            },
            "minItems": 1,
            "maxItems": 5
          }
        }
      },
      "listelement": {
        "type": "object",
        "required": [
          "fiscalCode",
          "noticeNumber"
        ],
        "properties": {
          "fiscalCode": {
            "type": "string",
            "pattern": "^[0-9]{11}$"
          },
          "noticeNumber": {
            "type": "string",
            "pattern": "^[0-9]{18}$"
          }
        }
      },
      "Error": {
        "type": "object",
        "required": [
          "error"
        ],
        "properties": {
          "error": {
            "type": "string",
            "example": "error message"
          }
        }
      },
      "CheckPositionResponse": {
        "type": "object",
        "required": [
          "esito"
        ],
        "properties": {
          "esito": {
            "type": "string",
            "enum": [
              "OK",
              "KO"
            ]
          }
        }
      },
      "ProblemJson": {
        "type": "object",
        "properties": {
          "title": {
            "type": "string",
            "description": "A short, summary of the problem type. Written in english and readable for engineers (usually not suited for non technical stakeholders and not localized); example: Service Unavailable"
          },
          "status": {
            "maximum": 600,
            "minimum": 100,
            "type": "integer",
            "description": "The HTTP status code generated by the origin server for this occurrence of the problem.",
            "format": "int32",
            "example": 200
          },
          "detail": {
            "type": "string",
            "description": "A human readable explanation specific to this occurrence of the problem.",
            "example": "There was an error processing the request"
          }
        }
      },
      "PaymentStatusRequest": {
        "required": [
          "caller"
        ],
        "type": "object",
        "properties": {
          "caller": {
            "type": "string"
          },
          "daysToGoBack": {
            "type": "integer",
            "format": "int32"
          }
        }
      },
      "PaymentStatusData": {
        "required": [
          "id",
          "pa_fiscal_code",
          "notice_id",
          "creditor_reference_id",
          "payment_token",
          "status",
          "inserted_timestamp",
          "updated_timestamp",
          "fk_position_payment",
          "inserted_by",
          "updated_by"
        ],
        "type": "object",
        "properties": {
          "id": {
            "type": "integer",
            "format": "int64",
            "description": "Identificativo univoco del pagamento nel sistema"
          },
          "pa_fiscal_code": {
            "type": "string",
            "description": "Codice fiscale dell'ente creditore (PA) che ha ricevuto il pagamento"
          },
          "notice_id": {
            "type": "string",
            "description": "Numero dell'avviso di pagamento (IUV) formato esteso 18 caratteri"
          },
          "creditor_reference_id": {
            "type": "string",
            "description": "Identificativo del creditore dal sistema del PSP"
          },
          "payment_token": {
            "type": "string",
            "description": "Token univoco a 32 caratteri che identifica il pagamento nel sistema nodo4"
          },
          "status": {
            "type": "string",
            "description": "Payment Status - Enum Stati: PAYING (IN CORSO), PAYING_RPT (IN CORSO), PAID_NORPT (OK), PAID (OK), FAILED_NORPT (KO), FAILED (KO), CANCELLED (KO), CANCELLED_NORPT (KO), NOTICE_GENERATED (OK), NOTICE_STORED (OK), NOTICE_SENT (OK), NOTIFIED (OK), PAYMENT_SENT (IN CORSO), PAYMENT_REFUSED (KO), PAYMENT_SEND_ERROR (KO), PAYMENT_ACCEPTED (OK), PAYMENT_UNKNOWN (IN CORSO), PAYMENT_RESERVED (IN CORSO).",
            "enum": [
              "PAYING",
              "PAYING_RPT",
              "PAID_NORPT",
              "PAID",
              "FAILED_NORPT",
              "FAILED",
              "CANCELLED",
              "CANCELLED_NORPT",
              "NOTICE_GENERATED",
              "NOTICE_STORED",
              "NOTICE_SENT",
              "NOTIFIED",
              "PAYMENT_SENT",
              "PAYMENT_REFUSED",
              "PAYMENT_SEND_ERROR",
              "PAYMENT_ACCEPTED",
              "PAYMENT_UNKNOWN",
              "PAYMENT_RESERVED"
            ]
          },
          "inserted_timestamp": {
            "type": "string",
            "format": "date-time",
            "description": "Data e ora di creazione del pagamento nel formato ISO 8601 con fuso orario"
          },
          "updated_timestamp": {
            "type": "string",
            "format": "date-time",
            "description": "Data e ora dell'ultimo aggiornamento dello stato nel formato ISO 8601 con fuso orario"
          },
          "fk_position_payment": {
            "type": "integer",
            "format": "int64",
            "description": "Identificativo esterno della posizione di pagamento nel sistema dell'ente"
          },
          "inserted_by": {
            "type": "string",
            "description": "Primitiva o attore che ha creato il pagamento (es. activatePaymentNoticeV2, closePayment-V2)"
          },
          "updated_by": {
            "type": "string",
            "description": "Primitiva o attore che ha aggiornato per ultimo lo stato del pagamento (es. nodoInviaRT, closePayment)"
          }
        }
      },
      "PaymentDataResponse": {
        "required": [
          "payment_status"
        ],
        "type": "object",
        "description": "Response contenente lo stato di un pagamento",
        "properties": {
          "payment_status": {
            "$ref": "#/components/schemas/PaymentStatusData",
            "description": "Oggetto contenente i dettagli dello stato del pagamento"
          }
        }
      }
    }
  }
}