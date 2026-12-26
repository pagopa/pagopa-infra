{
  "openapi": "3.0.0",
  "info": {
    "version": "2.0.0",
    "title": "Pagopa eCommerce services for assistance api V2",
    "description": "This microservice that expose eCommerce services for assistance api V2."
  },
  "servers": [
    {
      "url": "https://${hostname}"
    }
  ],
  "tags": [
    {
      "name": "eCommerce",
      "description": "Api's for performing transaction search on ecommerce DB",
      "externalDocs": {
        "url": "https://pagopa.atlassian.net/wiki/spaces/I/pages/492339720/pagoPA+eCommerce+Design+Review",
        "description": "Technical specifications"
      }
    }
  ],
  "paths": {
    "/ecommerce/searchTransaction": {
      "post": {
        "parameters": [
          {
            "in": "query",
            "name": "pageNumber",
            "schema": {
              "type": "integer",
              "default": 0
            },
            "required": true,
            "description": "Searched page number, starting from 0"
          },
          {
            "in": "query",
            "name": "pageSize",
            "schema": {
              "type": "integer",
              "minimum": 1,
              "maximum": 20,
              "default": 10
            },
            "required": true,
            "description": "Max element per page"
          }
        ],
        "tags": [
          "eCommerce"
        ],
        "operationId": "ecommerceSearchTransaction",
        "summary": "Search transaction by input parameters",
        "description": "GET with body payload - no resources created",
        "requestBody": {
          "$ref": "#/components/requestBodies/EcommerceSearchTransactionRequest"
        },
        "responses": {
          "200": {
            "description": "Transactions found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SearchTransactionResponse"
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
                }
              }
            }
          },
          "404": {
            "description": "Transaction not found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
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
                }
              }
            }
          }
        }
      }
    },
    "/helpdesk/searchTransaction": {
      "post": {
        "parameters": [
          {
            "in": "query",
            "name": "pageNumber",
            "schema": {
              "type": "integer",
              "default": 0
            },
            "required": true,
            "description": "Searched page number, starting from 0"
          },
          {
            "in": "query",
            "name": "pageSize",
            "schema": {
              "type": "integer",
              "minimum": 1,
              "maximum": 20,
              "default": 10
            },
            "required": true,
            "description": "Max element per page"
          }
        ],
        "tags": [
          "helpDesk"
        ],
        "operationId": "helpDeskSearchTransaction",
        "summary": "Search transaction by input parameters",
        "description": "GET with body payload - no resources created",
        "requestBody": {
          "$ref": "#/components/requestBodies/SearchTransactionRequest"
        },
        "responses": {
          "200": {
            "description": "Transactions found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/SearchTransactionResponse"
                },
                "example": {
                  "transactions": [
                    {
                      "userInfo": {
                        "userFiscalCode": "user_fiscal_code",
                        "notificationEmail": "test@test.it",
                        "surname": "Surname",
                        "name": "Name",
                        "username": "username",
                        "authenticationType": "auth type"
                      },
                      "transactionInfo": {
                        "creationDate": "2023-08-02T02:42:54.0000000+00:00",
                        "status": "status",
                        "statusDetails": "status detail",
                        "eventStatus": "NOTIFIED_OK",
                        "amount": 100,
                        "fee": 10,
                        "grandTotal": 110,
                        "rrn": "rrn",
                        "authorizationCode": "auth code",
                        "paymentMethodName": "payment method name",
                        "brand": "brand",
                        "authorizationRequestId": "authorizationRequestId",
                        "paymentGateway": "VPOS",
                        "correlationId": "30846e8f-efa1-47ad-abad-08cfb30e5c09",
                        "gatewayAuthorizationStatus": "EXECUTED",
                        "gatewayErrorCode": "000"
                      },
                      "paymentInfo": {
                        "origin": "string",
                        "details": [
                          {
                            "subject": "subject",
                            "iuv": "302001069073736640",
                            "rptId": "rptId",
                            "idTransaction": "paymentContextCode",
                            "paymentToken": "payment token",
                            "creditorInstitution": "66666666666",
                            "amount": 99999999,
                            "paFiscalCode": "77777777777"
                          }
                        ]
                      },
                      "pspInfo": {
                        "pspId": "EXAMPLEPSP",
                        "businessName": "businessName",
                        "idChannel": "13212880150_02_ONUS"
                      },
                      "product": "PM"
                    }
                  ],
                  "page": {
                    "current": 0,
                    "total": 0,
                    "results": 0
                  }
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
                }
              }
            }
          },
          "404": {
            "description": "Transaction not found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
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
                }
              }
            }
          }
        }
      }
    },
    "/ecommerce/deadletter-transactions": {
      "get": {
        "tags": [
          "eCommerce"
        ],
        "operationId": "listDeadletterTransactionsInternal",
        "summary": "List deadletter transactions with their actions",
        "description": "Returns the paginated list of deadletter transactions in the given date range, each one enriched with the list of actions taken on it. Rate limited to 1 request every 5 seconds for each subscription.\n",
        "parameters": [
          {
            "in": "query",
            "name": "fromDate",
            "required": true,
            "schema": {
              "type": "string",
              "format": "date",
              "example": "2025-08-19"
            },
            "description": "Start date of the range (format YYYY-MM-DD)"
          },
          {
            "in": "query",
            "name": "toDate",
            "required": true,
            "schema": {
              "type": "string",
              "format": "date",
              "example": "2025-08-19"
            },
            "description": "End date of the range (format YYYY-MM-DD). The range between fromDate and toDate cannot exceed 7 days"
          },
          {
            "in": "query",
            "name": "pageNumber",
            "required": true,
            "schema": {
              "type": "integer",
              "minimum": 0,
              "default": 0
            },
            "description": "Searched page number, starting from 0"
          },
          {
            "in": "query",
            "name": "pageSize",
            "required": true,
            "schema": {
              "type": "integer",
              "minimum": 1,
              "maximum": 20,
              "default": 10
            },
            "description": "Max element per page"
          }
        ],
        "responses": {
          "200": {
            "description": "Page of deadletter transactions with their actions",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/WatchdogDeadletterTransactionsResponse"
                }
              }
            }
          },
          "400": {
            "description": "Invalid request or query parameters (e.g. a date range longer than 7 days)",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          },
          "429": {
            "description": "Rate limit exceeded (1 request every 5 seconds)"
          },
          "500": {
            "description": "Internal server error",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          }
        }
      }
    },
    "/ecommerce/searchMetrics": {
      "post": {
        "tags": [
          "eCommerce"
        ],
        "operationId": "ecommerceSearchMetrics",
        "summary": "Search Metrics by input filters and time range",
        "description": "Search for aggregated transaction metrics based on optional filters  (clientId, pspId, paymentTypeCode) and a mandatory time range (max 1 hour).\n",
        "requestBody": {
          "$ref": "#/components/requestBodies/SearchMetricsRequest"
        },
        "responses": {
          "200": {
            "description": "Metrics found grouped by transaction status (as fixed JSON map)",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/TransactionMetricsResponse"
                }
              }
            }
          },
          "400": {
            "description": "Invalid input (e.g. missing required fields, time range > 1 hour)",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
                }
              }
            }
          },
          "404": {
            "description": "Metrics not found",
            "content": {
              "application/json": {
                "schema": {
                  "$ref": "#/components/schemas/ProblemJson"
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
      "DeadLetterEvent": {
        "type": "object",
        "description": "Dead letter event",
        "properties": {
          "queueName": {
            "type": "string",
            "description": "Name of the dead letter event source queue"
          },
          "data": {
            "type": "string",
            "description": "Dead letter event data"
          },
          "timestamp": {
            "type": "string",
            "format": "date-time",
            "description": "Dead letter event insertion date time"
          },
          "transactionInfo": {
            "$ref": "#/components/schemas/DeadLetterTransactionInfo",
            "description": "Dead letter transaction info"
          }
        },
        "required": [
          "queueName",
          "data",
          "timestamp"
        ]
      },
      "DeadLetterTransactionInfo": {
        "type": "object",
        "description": "Dead letter transaction info",
        "properties": {
          "transactionId": {
            "type": "string",
            "minLength": 32,
            "maxLength": 32
          },
          "authorizationRequestId": {
            "type": "string"
          },
          "eCommerceStatus": {
            "$ref": "https://raw.githubusercontent.com/pagopa/pagopa-ecommerce-transactions-service/main/api-spec/v1/transactions-api.yaml#/components/schemas/TransactionStatus"
          },
          "paymentGateway": {
            "type": "string",
            "description": "Payment gateway used to perform transaction"
          },
          "paymentTokens": {
            "type": "array",
            "items": {
              "type": "string"
            }
          },
          "pspId": {
            "type": "string"
          },
          "paymentMethodName": {
            "type": "string"
          },
          "grandTotal": {
            "$ref": "#/components/schemas/AmountEuroCents"
          },
          "rrn": {
            "type": "string"
          },
          "details": {
            "type": "object",
            "oneOf": [
              {
                "$ref": "#/components/schemas/NpgTransactionInfoDetailsData"
              },
              {
                "$ref": "#/components/schemas/RedirectTransactionInfoDetailsData"
              }
            ]
          }
        },
        "required": [
          "transactionId",
          "authorizationRequestId",
          "eCommerceStatus",
          "gateway"
        ]
      },
      "NpgTransactionInfoDetailsData": {
        "type": "object",
        "description": "Npg transaction info details",
        "properties": {
          "type": {
            "type": "string"
          },
          "operationResult": {
            "type": "string"
          },
          "operationId": {
            "type": "string"
          },
          "correlationId": {
            "type": "string",
            "format": "uuid",
            "description": "correlation id for a transaction executed with NPG"
          },
          "paymentEndToEndId": {
            "type": "string",
            "description": "NPG payment end to end id"
          }
        },
        "required": [
          "type"
        ]
      },
      "RedirectTransactionInfoDetailsData": {
        "type": "object",
        "description": "Npg transaction info details",
        "properties": {
          "type": {
            "type": "string"
          },
          "outcome": {
            "type": "string"
          }
        },
        "required": [
          "type"
        ]
      },
      "SearchNpgOperationsResponse": {
        "type": "object",
        "description": "",
        "properties": {
          "operations": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/Operation"
            }
          }
        }
      },
      "Operation": {
        "type": "object",
        "properties": {
          "additionalData": {
            "type": "object",
            "properties": {
              "authorizationCode": {
                "type": "string",
                "description": "A string representing the authorization code for the transaction."
              },
              "rrn": {
                "type": "string",
                "description": "A string representing the retrieval reference number (RRN) for the transaction."
              }
            },
            "additionalProperties": false,
            "description": "Object containing additional fields specific to the chosen payment method",
            "example": {
              "authorizationCode": "647189",
              "rrn": "BWtmt0ykQma3PElZ_k25vg"
            }
          },
          "operationAmount": {
            "type": "string",
            "description": "Operation amount in the payment currency",
            "example": "3545"
          },
          "operationCurrency": {
            "type": "string",
            "description": "Payment currency",
            "example": "EUR"
          },
          "operationId": {
            "type": "string",
            "example": "3470744"
          },
          "operationResult": {
            "$ref": "#/components/schemas/OperationResult"
          },
          "operationTime": {
            "type": "string",
            "description": "Operation time in ISO 8601 format",
            "example": "2022-09-01T01:20:00.000Z"
          },
          "operationType": {
            "$ref": "#/components/schemas/OperationType"
          },
          "orderId": {
            "maxLength": 27,
            "type": "string",
            "description": "Merchant order id, unique in the merchant domain",
            "example": "btid2384983"
          },
          "paymentCircuit": {
            "$ref": "#/components/schemas/PaymentCircuit"
          },
          "paymentEndToEndId": {
            "maxLength": 35,
            "type": "string",
            "description": "It is defined by the circuit to uniquely identify the transaction. Required for circuid reconciliation purposes.",
            "example": "e723hedsdew"
          },
          "paymentMethod": {
            "$ref": "#/components/schemas/PaymentMethod"
          }
        }
      },
      "OperationResult": {
        "type": "string",
        "description": "Transaction output:\n* AUTHORIZED - Payment authorized\n* EXECUTED - Payment confirmed, verification successfully executed\n* DECLINED - Declined by the Issuer during the authorization phase\n* DENIED_BY_RISK - Negative outcome of the transaction risk analysis\n* THREEDS_VALIDATED - 3DS authentication OK or 3DS skipped (non-secure payment)  \n* THREEDS_FAILED - cancellation or authentication failure during 3DS\n* PENDING - Payment ongoing. Follow up notifications are expected\n* CANCELED - Canceled by the cardholder\n* VOIDED - Online reversal of the full authorized amount\n* REFUNDED - Full or partial amount refunded\n* FAILED - Payment failed due to technical reasons\n",
        "example": "AUTHORIZED",
        "enum": [
          "AUTHORIZED",
          "EXECUTED",
          "DECLINED",
          "DENIED_BY_RISK",
          "THREEDS_VALIDATED",
          "THREEDS_FAILED",
          "PENDING",
          "CANCELED",
          "VOIDED",
          "REFUNDED",
          "FAILED"
        ]
      },
      "OperationType": {
        "type": "string",
        "description": "It indicates the purpose of the request:\n* AUTHORIZATION - any authorization with explicit capture\n* CAPTURE - a captured authorization or an implicit captured payment\n* VOID - reversal of an authorization\n* REFUND - refund of a captured amount\n* CANCEL - the rollback of an capture, refund.\n",
        "example": "CAPTURE",
        "enum": [
          "AUTHORIZATION",
          "CAPTURE",
          "VOID",
          "REFUND",
          "CANCEL"
        ]
      },
      "PaymentMethod": {
        "type": "string",
        "description": "* CARD - Any card circuit\n* APM - Alternative payment method\n",
        "example": "CARD",
        "enum": [
          "CARD",
          "APM"
        ]
      },
      "PaymentCircuit": {
        "type": "string",
        "description": "one of the payment circuit values returned by the GET payment_methods web service. The list may include (but not limited to) VISA, MC, AMEX, DINERS, GOOGLE_PAY, APPLE_PAY, PAYPAL, BANCONTACT, BANCOMAT_PAY, MYBANK, PIS, AMAZON_PAY, ALIPAY.\"\n",
        "example": "VISA"
      },
      "PositionPaymentSnapshotDto": {
        "type": "object",
        "properties": {
          "id": {
            "type": "integer",
            "format": "int64"
          },
          "pa_fiscal_code": {
            "type": "string"
          },
          "notice_id": {
            "type": "string"
          },
          "creditor_reference_id": {
            "type": "string"
          },
          "payment_token": {
            "type": "string"
          },
          "status": {
            "type": "string"
          },
          "inserted_timestamp": {
            "$ref": "#/components/schemas/Instant"
          },
          "updated_timestamp": {
            "$ref": "#/components/schemas/Instant"
          },
          "fk_position_payment": {
            "type": "integer",
            "format": "int64"
          },
          "inserted_by": {
            "type": "string"
          },
          "updated_by": {
            "type": "string"
          }
        }
      },
      "Instant": {
        "type": "string",
        "format": "date-time",
        "example": "2022-03-10T16:15:50Z"
      },
      "WatchdogDeadletterTransactionsResponse": {
        "type": "object",
        "properties": {
          "deadletterTransactions": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/WatchdogDeadletterTransaction"
            }
          },
          "page": {
            "$ref": "#/components/schemas/WatchdogPageInfo"
          }
        },
        "required": [
          "deadletterTransactions",
          "page"
        ]
      },
      "WatchdogPageInfo": {
        "type": "object",
        "description": "Information about the returned query page",
        "properties": {
          "current": {
            "type": "integer",
            "description": "Current returned page index (0-based)"
          },
          "total": {
            "type": "integer",
            "description": "Total pages for the query (based on requested page size)"
          },
          "results": {
            "type": "integer",
            "description": "Transactions returned into the current page"
          }
        },
        "required": [
          "current",
          "total",
          "results"
        ]
      },
      "WatchdogDeadletterTransaction": {
        "type": "object",
        "properties": {
          "transactionId": {
            "type": "string"
          },
          "insertionDate": {
            "type": "string",
            "format": "date-time"
          },
          "paymentToken": {
            "type": "string"
          },
          "paymentMethodName": {
            "type": "string"
          },
          "pspId": {
            "type": "string"
          },
          "eCommerceStatus": {
            "type": "string"
          },
          "gatewayAuthorizationStatus": {
            "type": "string"
          },
          "nodoStatus": {
            "type": "string"
          },
          "paymentEndToEndId": {
            "type": "string"
          },
          "operationId": {
            "type": "string"
          },
          "deadletterTransactionDetails": {
            "$ref": "#/components/schemas/DeadLetterEvent"
          },
          "eCommerceDetails": {
            "$ref": "#/components/schemas/TransactionResult"
          },
          "nodoDetails": {
            "$ref": "#/components/schemas/PositionPaymentSnapshotDto"
          },
          "npgDetails": {
            "$ref": "#/components/schemas/SearchNpgOperationsResponse"
          },
          "actions": {
            "type": "array",
            "description": "Actions taken on the deadletter transaction",
            "items": {
              "$ref": "#/components/schemas/WatchdogDeadletterTransactionAction"
            }
          }
        },
        "required": [
          "transactionId",
          "insertionDate",
          "actions"
        ]
      },
      "WatchdogDeadletterTransactionAction": {
        "type": "object",
        "properties": {
          "id": {
            "type": "string"
          },
          "transactionId": {
            "type": "string"
          },
          "userId": {
            "type": "string"
          },
          "action": {
            "type": "object",
            "properties": {
              "value": {
                "type": "string"
              },
              "type": {
                "type": "string",
                "enum": [
                  "FINAL",
                  "NOT_FINAL"
                ]
              }
            },
            "required": [
              "value",
              "type"
            ]
          },
          "timestamp": {
            "type": "string",
            "format": "date-time"
          }
        },
        "required": [
          "id",
          "transactionId",
          "userId",
          "action",
          "timestamp"
        ]
      },
      "ProblemJson": {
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
      },
      "SearchTransactionRequestFiscalCode": {
        "type": "object",
        "description": "Search transaction by user fiscal code",
        "properties": {
          "type": {
            "type": "string"
          },
          "userFiscalCode": {
            "type": "string",
            "minLength": 16,
            "maxLength": 16
          }
        },
        "required": [
          "type",
          "userFiscalCode"
        ],
        "example": {
          "type": "USER_FISCAL_CODE",
          "userFiscalCode": "MRGHRN97L02C469W"
        }
      },
      "SearchTransactionRequestRRN": {
        "type": "object",
        "description": "Search transaction by RRN (retrieve reference number)",
        "properties": {
          "type": {
            "type": "string"
          },
          "rrn": {
            "type": "string"
          }
        },
        "required": [
          "type",
          "rrn"
        ],
        "example": {
          "type": "RRN",
          "rrn": "rrn"
        }
      },
      "SearchTransactionRequestEndToEndId": {
        "type": "object",
        "description": "Search transaction by payment gateway end to end id",
        "properties": {
          "type": {
            "type": "string"
          },
          "endToEndId": {
            "type": "string"
          }
        },
        "required": [
          "type",
          "endToEndId"
        ],
        "example": {
          "type": "END_TO_END_ID",
          "endToEndId": "endToEndId"
        }
      },
      "SearchTransactionRequestAuthorizationRequestId": {
        "type": "object",
        "description": "Search transaction by payment gateway authorization request id",
        "properties": {
          "type": {
            "type": "string"
          },
          "authorizationRequestId": {
            "type": "string"
          }
        },
        "required": [
          "type",
          "authorizationRequestId"
        ],
        "example": {
          "type": "AUTHORIZATION_REQUEST_ID",
          "authorizationRequestId": "authorizationRequestId"
        }
      },
      "SearchTransactionRequestEmail": {
        "type": "object",
        "description": "Search transaction by user fiscal code",
        "properties": {
          "type": {
            "type": "string"
          },
          "userEmail": {
            "type": "string",
            "pattern": "(?:[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+(?:\\.[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+)*|\"(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21\\x23-\\x5b\\x5d-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])*\")@(?:(?:[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?\\.)+[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?|\\[(?:(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?)\\.){3}(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?|[a-zA-Z0-9-]*[a-zA-Z0-9]:(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21-\\x5a\\x53-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])+)\\])"
          }
        },
        "required": [
          "type",
          "userEmail"
        ],
        "example": {
          "type": "USER_EMAIL",
          "userEmail": "mario.rossi@pagopa.it"
        }
      },
      "SearchTransactionResponse": {
        "type": "object",
        "description": "TransactionResponse",
        "properties": {
          "transactions": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/TransactionResult"
            }
          },
          "page": {
            "$ref": "#/components/schemas/PageInfo"
          }
        },
        "required": [
          "transactions",
          "page"
        ]
      },
      "SearchTransactionRequestRptId": {
        "type": "object",
        "description": "Search transaction by user fiscal code",
        "properties": {
          "type": {
            "type": "string"
          },
          "rptId": {
            "type": "string",
            "pattern": "^([0-9]{29})$"
          }
        },
        "required": [
          "type",
          "rptId"
        ],
        "example": {
          "type": "RPT_ID",
          "rptId": "77777777777302011111111111111"
        }
      },
      "SearchTransactionRequestPaymentToken": {
        "type": "object",
        "description": "Search transaction by payment token",
        "properties": {
          "type": {
            "type": "string"
          },
          "paymentToken": {
            "type": "string"
          }
        },
        "required": [
          "type",
          "paymentToken"
        ],
        "example": {
          "type": "PAYMENT_TOKEN",
          "paymentToken": "paymentToken"
        }
      },
      "SearchTransactionRequestTransactionId": {
        "type": "object",
        "description": "Search transaction by transaction id",
        "properties": {
          "type": {
            "type": "string"
          },
          "transactionId": {
            "type": "string",
            "minLength": 32,
            "maxLength": 32
          }
        },
        "required": [
          "type",
          "transactionId"
        ],
        "example": {
          "type": "TRANSACTION_ID",
          "transactionId": "c9644451389e47b0a7d8e9d488fcd502"
        }
      },
      "TransactionResult": {
        "type": "object",
        "description": "TransactionResponse",
        "properties": {
          "userInfo": {
            "$ref": "#/components/schemas/UserInfo"
          },
          "transactionInfo": {
            "$ref": "#/components/schemas/TransactionInfo"
          },
          "paymentInfo": {
            "$ref": "#/components/schemas/PaymentInfo"
          },
          "pspInfo": {
            "$ref": "#/components/schemas/PspInfo"
          },
          "product": {
            "$ref": "#/components/schemas/Product"
          }
        },
        "required": [
          "userInfo",
          "transactionInfo",
          "paymentInfo",
          "pspInfo",
          "product"
        ]
      },
      "UserInfo": {
        "type": "object",
        "description": "User information",
        "properties": {
          "userFiscalCode": {
            "type": "string",
            "minLength": 16,
            "maxLength": 16
          },
          "notificationEmail": {
            "type": "string",
            "pattern": "(?:[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+(?:\\.[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+)*|\"(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21\\x23-\\x5b\\x5d-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])*\")@(?:(?:[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?\\.)+[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?|\\[(?:(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?)\\.){3}(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?|[a-zA-Z0-9-]*[a-zA-Z0-9]:(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21-\\x5a\\x53-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])+)\\])"
          },
          "surname": {
            "type": "string",
            "maxLength": 512
          },
          "name": {
            "type": "string",
            "maxLength": 512
          },
          "username": {
            "type": "string",
            "maxLength": 128
          },
          "authenticationType": {
            "type": "string"
          }
        },
        "example": {
          "userFiscalCode": "user_fiscal_code",
          "notificationEmail": "test@test.it",
          "surname": "Surname",
          "name": "Name",
          "username": "username",
          "authenticationType": "auth type"
        }
      },
      "EventInfo": {
        "type": "object",
        "description": "Event info",
        "properties": {
          "creationDate": {
            "type": "string",
            "format": "date-time"
          },
          "eventCode": {
            "type": "string"
          },
          "errorDetails": {
            "$ref": "#/components/schemas/ErrorDetails"
          }
        },
        "required": [
          "creationDate",
          "eventCode"
        ],
        "example": {
          "creationDate": "2023-08-07T15:32:56.592Z",
          "eventCode": "TRANSACTION_ACTIVATED_EVENT",
          "errorDetails": {
            "httpErrorCode": 500,
            "description": "Internal server error",
            "errorType": "COMMUNICATION_ERROR"
          }
        }
      },
      "ErrorDetails": {
        "type": "object",
        "description": "Error details",
        "properties": {
          "httpErrorCode": {
            "$ref": "#/components/schemas/HttpStatusCode"
          },
          "description": {
            "type": "string",
            "description": "error description"
          },
          "errorType": {
            "type": "string",
            "description": "error type"
          }
        },
        "required": [
          "description",
          "errorType"
        ]
      },
      "TransactionInfo": {
        "type": "object",
        "description": "Transaction info",
        "properties": {
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "transaction creation date"
          },
          "status": {
            "type": "string"
          },
          "statusDetails": {
            "type": "string"
          },
          "events": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/EventInfo"
            }
          },
          "eventStatus": {
            "$ref": "https://raw.githubusercontent.com/pagopa/pagopa-ecommerce-transactions-service/main/api-spec/v1/transactions-api.yaml#/components/schemas/TransactionStatus"
          },
          "amount": {
            "$ref": "#/components/schemas/AmountEuroCents"
          },
          "fee": {
            "$ref": "#/components/schemas/AmountEuroCents"
          },
          "grandTotal": {
            "$ref": "#/components/schemas/AmountEuroCents"
          },
          "rrn": {
            "type": "string"
          },
          "authorizationCode": {
            "type": "string"
          },
          "authorizationOperationId": {
            "type": "string",
            "description": "Operation id for authorization. Present only if the payment gateway is NPG"
          },
          "refundOperationId": {
            "type": "string",
            "description": "Operation id for the refund. Present only if the payment gateway is NPG"
          },
          "paymentMethodName": {
            "type": "string"
          },
          "paymentTypeCode": {
            "type": "string",
            "description": "AFM payment type code (e.g. CP, PPAL, BPAY)"
          },
          "brand": {
            "type": "string"
          },
          "authorizationRequestId": {
            "type": "string",
            "description": "Authorization request id"
          },
          "paymentGateway": {
            "type": "string",
            "description": "Payment gateway used to perform transaction"
          },
          "correlationId": {
            "type": "string",
            "format": "uuid",
            "description": "correlation id for a transaction executed with NPG"
          },
          "gatewayAuthorizationStatus": {
            "type": "string",
            "description": "payment gateway authorization status"
          },
          "gatewayErrorCode": {
            "type": "string",
            "description": "payment gateway authorization error code"
          }
        },
        "example": {
          "creationDate": "2023-08-02T14:42:54.047",
          "status": "status",
          "statusDetails": "status detail",
          "eventStatus": "NOTIFIED_OK",
          "amount": 100,
          "fee": 10,
          "grandTotal": 110,
          "rrn": "rrn",
          "authorizationCode": "auth code",
          "authorizationOperationId": "009911013",
          "refundOperationId": "645561643244",
          "paymentMethodName": "payment method name",
          "brand": "brand",
          "authorizationRequestId": "authorizationRequestId",
          "paymentGateway": "VPOS",
          "correlationId": "30846e8f-efa1-47ad-abad-08cfb30e5c09",
          "gatewayAuthorizationStatus": "DECLINED",
          "gatewayErrorCode": "121"
        }
      },
      "PaymentInfo": {
        "type": "object",
        "description": "Payment info",
        "properties": {
          "origin": {
            "type": "string"
          },
          "idTransaction": {
            "type": "string"
          },
          "details": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/PaymentDetailInfo"
            }
          }
        }
      },
      "PaymentDetailInfo": {
        "type": "object",
        "description": "Payment details",
        "properties": {
          "subject": {
            "type": "string"
          },
          "iuv": {
            "type": "string"
          },
          "rptId": {
            "type": "string"
          },
          "amount": {
            "$ref": "#/components/schemas/AmountEuroCents"
          },
          "paymentToken": {
            "type": "string"
          },
          "creditorInstitution": {
            "type": "string"
          },
          "paFiscalCode": {
            "type": "string"
          }
        },
        "example": {
          "subject": "subject",
          "iuv": "302001069073736640",
          "rptId": "rptId",
          "idTransaction": "paymentContextCode",
          "paymentToken": "payment token",
          "creditorInstitution": "66666666666",
          "amount": 99999999,
          "paFiscalCode": "77777777777"
        }
      },
      "PspInfo": {
        "type": "object",
        "description": "PSP info",
        "properties": {
          "pspId": {
            "type": "string"
          },
          "businessName": {
            "type": "string"
          },
          "idChannel": {
            "type": "string"
          }
        },
        "example": {
          "pspId": "EXAMPLEPSP",
          "businessName": "businessName",
          "idChannel": "13212880150_02_ONUS"
        }
      },
      "AmountEuroCents": {
        "description": "Amount for payments, in euro cents",
        "type": "integer",
        "minimum": 0,
        "maximum": 99999999
      },
      "PageInfo": {
        "description": "Information about the returned query page",
        "type": "object",
        "properties": {
          "current": {
            "type": "integer",
            "description": "Current returned page index (0-based)"
          },
          "total": {
            "type": "integer",
            "description": "Total pages for the query (based on requested page size)"
          },
          "results": {
            "type": "integer",
            "description": "Transactions returned into the current page"
          }
        },
        "required": [
          "current",
          "results",
          "total"
        ]
      },
      "Product": {
        "type": "string",
        "enum": [
          "PM",
          "ECOMMERCE"
        ],
        "description": "Product from which transaction belongs"
      },
      "PmSearchTransactionRequest": {
        "type": "object",
        "oneOf": [
          {
            "$ref": "#/components/schemas/SearchTransactionRequestFiscalCode"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestEmail"
          }
        ],
        "discriminator": {
          "propertyName": "type",
          "mapping": {
            "USER_FISCAL_CODE": "#/components/schemas/SearchTransactionRequestFiscalCode",
            "USER_EMAIL": "#/components/schemas/SearchTransactionRequestEmail"
          }
        }
      },
      "EcommerceSearchTransactionRequest": {
        "type": "object",
        "oneOf": [
          {
            "$ref": "#/components/schemas/SearchTransactionRequestRptId"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestPaymentToken"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestTransactionId"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestEmail"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestFiscalCode"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestRRN"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestAuthorizationRequestId"
          },
          {
            "$ref": "#/components/schemas/SearchTransactionRequestEndToEndId"
          }
        ],
        "discriminator": {
          "propertyName": "type",
          "mapping": {
            "RPT_ID": "#/components/schemas/SearchTransactionRequestRptId",
            "PAYMENT_TOKEN": "#/components/schemas/SearchTransactionRequestPaymentToken",
            "TRANSACTION_ID": "#/components/schemas/SearchTransactionRequestTransactionId",
            "USER_EMAIL": "#/components/schemas/SearchTransactionRequestEmail",
            "USER_FISCAL_CODE": "#/components/schemas/SearchTransactionRequestFiscalCode",
            "RRN": "#/components/schemas/SearchTransactionRequestRRN",
            "AUTHORIZATION_REQUEST_ID": "#/components/schemas/SearchTransactionRequestAuthorizationRequestId",
            "END_TO_END_ID": "#/components/schemas/SearchTransactionRequestEndToEndId"
          }
        }
      },
      "SearchPaymentMethodRequestFiscalCode": {
        "type": "object",
        "description": "Search transaction by user fiscal code",
        "properties": {
          "type": {
            "type": "string"
          },
          "userFiscalCode": {
            "type": "string",
            "minLength": 16,
            "maxLength": 16
          }
        },
        "required": [
          "type",
          "userFiscalCode"
        ],
        "example": {
          "type": "USER_FISCAL_CODE",
          "userFiscalCode": "MRGHRN97L02C469W"
        }
      },
      "SearchPaymentMethodRequestEmail": {
        "type": "object",
        "description": "Search transaction by user fiscal code",
        "properties": {
          "type": {
            "type": "string"
          },
          "userEmail": {
            "type": "string",
            "pattern": "(?:[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+(?:\\.[a-zA-Z0-9!#$%&'*+\\/=?^_`{|}~-]+)*|\"(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21\\x23-\\x5b\\x5d-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])*\")@(?:(?:[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?\\.)+[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?|\\[(?:(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?)\\.){3}(?:25[0-5]|2[0-4]\\d|[01]?\\d\\d?|[a-zA-Z0-9-]*[a-zA-Z0-9]:(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21-\\x5a\\x53-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])+)\\])"
          }
        },
        "required": [
          "type",
          "userEmail"
        ],
        "example": {
          "type": "USER_EMAIL",
          "userEmail": "mario.rossi@pagopa.it"
        }
      },
      "PaypalDetailInfo": {
        "type": "object",
        "description": "PaypalDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'PAYPAL'",
            "example": "PAYPAL"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "ppayEmail": {
            "type": "string",
            "description": "Email linked to the paypal account"
          }
        },
        "required": [
          "type",
          "creationDate",
          "ppayEmail"
        ]
      },
      "BankAccountDetailInfo": {
        "type": "object",
        "description": "BankAccountDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'BANK_ACCOUNT'",
            "example": "BANK_ACCOUNT"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "bankName": {
            "type": "string",
            "description": "The identifying name of the bank"
          },
          "bankState": {
            "type": "string",
            "description": "The bank state"
          }
        },
        "required": [
          "type",
          "creationDate",
          "bankName"
        ]
      },
      "CardDetailInfo": {
        "type": "object",
        "description": "CardDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'CARD'",
            "example": "CARD"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "idPsp": {
            "type": "string",
            "description": "The identifier of the psp"
          },
          "cardBin": {
            "type": "string",
            "description": "The card bin number"
          },
          "cardNumber": {
            "type": "string",
            "description": "The card number obfuscated"
          }
        },
        "required": [
          "type",
          "creationDate"
        ]
      },
      "BancomatDetailInfo": {
        "type": "object",
        "description": "BancomatDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'BANCOMAT'",
            "example": "BANCOMAT"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "bancomatAbi": {
            "type": "string",
            "description": "The bancomat abi"
          },
          "bancomatNumber": {
            "type": "string",
            "description": "The bancomat number"
          }
        },
        "required": [
          "type",
          "creationDate"
        ]
      },
      "BpayDetailInfo": {
        "type": "object",
        "description": "BpayDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'BPAY'",
            "example": "BPAY"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "idPsp": {
            "type": "string",
            "description": "The identifier of the psp"
          },
          "bpayName": {
            "type": "string",
            "description": "Name of the institution providing the service"
          },
          "bpayPhoneNumber": {
            "type": "string",
            "description": "Phone number connected to the BancomatPay account"
          }
        },
        "required": [
          "type",
          "creationDate"
        ]
      },
      "SatispayDetailInfo": {
        "type": "object",
        "description": "SatispayDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'SATISPAY'",
            "example": "SATISPAY"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "idPsp": {
            "type": "string",
            "description": "The identifier of the psp"
          }
        },
        "required": [
          "type",
          "creationDate"
        ]
      },
      "GenericMethodDetailInfo": {
        "type": "object",
        "description": "GenericMethodDetailInfo",
        "properties": {
          "type": {
            "type": "string",
            "description": "property discriminator, used to discriminate the wallet detail. Fixed value 'GENERIC_METHOD'",
            "example": "GENERIC_METHOD"
          },
          "creationDate": {
            "type": "string",
            "format": "date-time",
            "description": "The creation date"
          },
          "description": {
            "type": "string",
            "description": "A description of the generic method"
          }
        },
        "required": [
          "type",
          "creationDate"
        ]
      },
      "PaymentMethodDetail": {
        "type": "object",
        "oneOf": [
          {
            "$ref": "#/components/schemas/BankAccountDetailInfo"
          },
          {
            "$ref": "#/components/schemas/PaypalDetailInfo"
          },
          {
            "$ref": "#/components/schemas/CardDetailInfo"
          },
          {
            "$ref": "#/components/schemas/BancomatDetailInfo"
          },
          {
            "$ref": "#/components/schemas/BpayDetailInfo"
          },
          {
            "$ref": "#/components/schemas/SatispayDetailInfo"
          },
          {
            "$ref": "#/components/schemas/GenericMethodDetailInfo"
          }
        ],
        "discriminator": {
          "propertyName": "type",
          "mapping": {
            "PAYPAL": "#/components/schemas/PaypalDetailInfo",
            "BANK_ACCOUNT": "#/components/schemas/BankAccountDetailInfo",
            "CARD": "#/components/schemas/CardDetailInfo",
            "BANCOMAT": "#/components/schemas/BancomatDetailInfo",
            "BPAY": "#/components/schemas/BpayDetailInfo",
            "SATISPAY": "#/components/schemas/SatispayDetailInfo",
            "GENERIC_METHOD": "#/components/schemas/GenericMethodDetailInfo"
          }
        }
      },
      "SearchPaymentMethodResponse": {
        "type": "object",
        "description": "SearchPaymentMethodResponse",
        "properties": {
          "fiscalCode": {
            "type": "string",
            "description": "The user fiscal code"
          },
          "notificationEmail": {
            "type": "string",
            "description": "The user notification email"
          },
          "name": {
            "type": "string",
            "description": "The name of the user"
          },
          "surname": {
            "type": "string",
            "description": "The surname of the user"
          },
          "username": {
            "type": "string",
            "description": "The username of the user"
          },
          "status": {
            "type": "string",
            "description": "The user state."
          },
          "paymentMethods": {
            "type": "array",
            "items": {
              "$ref": "#/components/schemas/PaymentMethodDetail"
            }
          }
        },
        "required": [
          "fiscalCode",
          "notificationEmail",
          "name",
          "surname",
          "username",
          "status"
        ]
      },
      "SearchMetricsRequest": {
        "type": "object",
        "properties": {
          "clientId": {
            "type": "string",
            "description": "Filter by client ID"
          },
          "pspId": {
            "type": "string",
            "description": "Filter by PSP ID"
          },
          "paymentTypeCode": {
            "type": "string",
            "description": "Filter by payment type code"
          },
          "timeRange": {
            "type": "object",
            "required": [
              "startDate",
              "endDate"
            ],
            "properties": {
              "startDate": {
                "type": "string",
                "format": "date-time",
                "description": "Start datetime (must be within one hour of endDate)"
              },
              "endDate": {
                "type": "string",
                "format": "date-time",
                "description": "End datetime (must be within one hour of startDate)"
              }
            }
          }
        },
        "required": [
          "timeRange",
          "clientId",
          "pspId",
          "paymentTypeCode"
        ],
        "example": {
          "clientId": "client-app-123",
          "pspId": "psp-001",
          "paymentTypeCode": "TYPE_ABC",
          "timeRange": {
            "startDate": "2023-11-30T14:00:00.000Z",
            "endDate": "2023-11-30T14:59:59.999Z"
          }
        }
      },
      "TransactionMetricsResponse": {
        "type": "object",
        "description": "Metrics grouped by transaction status (full map with all statuses)",
        "properties": {
          "ACTIVATED": {
            "type": "integer",
            "minimum": 0
          },
          "AUTHORIZATION_REQUESTED": {
            "type": "integer",
            "minimum": 0
          },
          "AUTHORIZATION_COMPLETED": {
            "type": "integer",
            "minimum": 0
          },
          "CLOSURE_REQUESTED": {
            "type": "integer",
            "minimum": 0
          },
          "CLOSED": {
            "type": "integer",
            "minimum": 0
          },
          "CLOSURE_ERROR": {
            "type": "integer",
            "minimum": 0
          },
          "NOTIFIED_OK": {
            "type": "integer",
            "minimum": 0
          },
          "NOTIFIED_KO": {
            "type": "integer",
            "minimum": 0
          },
          "NOTIFICATION_ERROR": {
            "type": "integer",
            "minimum": 0
          },
          "NOTIFICATION_REQUESTED": {
            "type": "integer",
            "minimum": 0
          },
          "EXPIRED": {
            "type": "integer",
            "minimum": 0
          },
          "REFUNDED": {
            "type": "integer",
            "minimum": 0
          },
          "CANCELED": {
            "type": "integer",
            "minimum": 0
          },
          "EXPIRED_NOT_AUTHORIZED": {
            "type": "integer",
            "minimum": 0
          },
          "UNAUTHORIZED": {
            "type": "integer",
            "minimum": 0
          },
          "REFUND_ERROR": {
            "type": "integer",
            "minimum": 0
          },
          "REFUND_REQUESTED": {
            "type": "integer",
            "minimum": 0
          },
          "CANCELLATION_REQUESTED": {
            "type": "integer",
            "minimum": 0
          },
          "CANCELLATION_EXPIRED": {
            "type": "integer",
            "minimum": 0
          }
        },
        "example": {
          "ACTIVATED": 12,
          "CLOSED": 45,
          "NOTIFIED_OK": 20,
          "EXPIRED": 0,
          "REFUNDED": 0,
          "CANCELED": 0,
          "EXPIRED_NOT_AUTHORIZED": 0,
          "UNAUTHORIZED": 0,
          "REFUND_ERROR": 0,
          "REFUND_REQUESTED": 0,
          "CANCELLATION_REQUESTED": 0,
          "CANCELLATION_EXPIRED": 0,
          "AUTHORIZATION_REQUESTED": 0,
          "AUTHORIZATION_COMPLETED": 0,
          "CLOSURE_REQUESTED": 0,
          "CLOSURE_ERROR": 0,
          "NOTIFIED_KO": 0,
          "NOTIFICATION_ERROR": 0,
          "NOTIFICATION_REQUESTED": 0
        }
      }
    },
    "requestBodies": {
      "PmSearchTransactionRequest": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "oneOf": [
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestFiscalCode"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestEmail"
                }
              ],
              "discriminator": {
                "propertyName": "type",
                "mapping": {
                  "USER_FISCAL_CODE": "#/components/schemas/SearchTransactionRequestFiscalCode",
                  "USER_EMAIL": "#/components/schemas/SearchTransactionRequestEmail"
                }
              }
            },
            "examples": {
              "search by user fiscal code": {
                "value": {
                  "type": "USER_FISCAL_CODE",
                  "userFiscalCode": "user_fiscal_code"
                }
              },
              "search by user email": {
                "value": {
                  "type": "USER_EMAIL",
                  "userEmail": "test@test.it"
                }
              }
            }
          }
        }
      },
      "PmSearchTransactionResponse": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "$ref": "#/components/schemas/SearchTransactionResponse"
            }
          }
        }
      },
      "EcommerceSearchTransactionRequest": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "oneOf": [
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestRptId"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestPaymentToken"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestTransactionId"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestEmail"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestFiscalCode"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestRRN"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestAuthorizationRequestId"
                },
                {
                  "$ref": "#/components/schemas/SearchTransactionRequestEndToEndId"
                }
              ],
              "discriminator": {
                "propertyName": "type",
                "mapping": {
                  "RPT_ID": "#/components/schemas/SearchTransactionRequestRptId",
                  "PAYMENT_TOKEN": "#/components/schemas/SearchTransactionRequestPaymentToken",
                  "TRANSACTION_ID": "#/components/schemas/SearchTransactionRequestTransactionId",
                  "USER_EMAIL": "#/components/schemas/SearchTransactionRequestEmail",
                  "USER_FISCAL_CODE": "#/components/schemas/SearchTransactionRequestUserFiscalCode",
                  "RRN": "#/components/schemas/SearchTransactionRequestRRN",
                  "AUTHORIZATION_REQUEST_ID": "#/components/schemas/SearchTransactionRequestAuthorizationRequestId",
                  "END_TO_END_ID": "#/components/schemas/SearchTransactionRequestEndToEndId"
                }
              }
            },
            "examples": {
              "search by rpt id": {
                "value": {
                  "type": "RPT_ID",
                  "rptId": "77777777777111111111111111111"
                }
              },
              "search by payment token": {
                "value": {
                  "type": "PAYMENT_TOKEN",
                  "paymentToken": "paymentToken"
                }
              },
              "search by transaction id": {
                "value": {
                  "type": "TRANSACTION_ID",
                  "transactionId": "transactionId"
                }
              },
              "search by user email": {
                "value": {
                  "type": "USER_EMAIL",
                  "userEmail": "test@test.it"
                }
              },
              "search by user fiscal code": {
                "value": {
                  "type": "USER_FISCAL_CODE",
                  "userFiscalCode": "user_fiscal_code"
                }
              },
              "search by authorization request id (NPG order id or redirect psp transactionId)": {
                "value": {
                  "type": "AUTHORIZATION_REQUEST_ID",
                  "authorizationRequestId": "authId"
                }
              },
              "search by RRN": {
                "value": {
                  "type": "RRN",
                  "rrn": "rrn"
                }
              },
              "search by user end to end id (NPG payment gateway specific)": {
                "value": {
                  "type": "END_TO_END_ID",
                  "endToEndId": "endToEndId"
                }
              }
            }
          }
        }
      },
      "EcommerceSearchTransactionResponse": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "$ref": "#/components/schemas/SearchTransactionResponse"
            }
          }
        }
      },
      "SearchTransactionRequest": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "oneOf": [
                {
                  "$ref": "#/components/schemas/PmSearchTransactionRequest"
                },
                {
                  "$ref": "#/components/schemas/EcommerceSearchTransactionRequest"
                }
              ],
              "discriminator": {
                "propertyName": "type",
                "mapping": {
                  "USER_FISCAL_CODE": "#/components/schemas/SearchTransactionRequestFiscalCode",
                  "USER_EMAIL": "#/components/schemas/SearchTransactionRequestEmail",
                  "RPT_ID": "#/components/schemas/SearchTransactionRequestRptId",
                  "PAYMENT_TOKEN": "#/components/schemas/SearchTransactionRequestPaymentToken",
                  "TRANSACTION_ID": "#/components/schemas/SearchTransactionRequestTransactionId"
                }
              }
            },
            "examples": {
              "search by user fiscal code": {
                "value": {
                  "type": "USER_FISCAL_CODE",
                  "userFiscalCode": "user_fiscal_code"
                }
              },
              "search by user email": {
                "value": {
                  "type": "USER_EMAIL",
                  "userEmail": "test@test.it"
                }
              },
              "search by rpt id": {
                "value": {
                  "type": "RPT_ID",
                  "rptId": "77777777777111111111111111111"
                }
              },
              "search by payment token": {
                "value": {
                  "type": "PAYMENT_TOKEN",
                  "paymentToken": "paymentToken"
                }
              },
              "search by transaction id": {
                "value": {
                  "type": "TRANSACTION_ID",
                  "transactionId": "transactionId"
                }
              },
              "search by authorization request id (NPG order id or redirect psp transactionId)": {
                "value": {
                  "type": "AUTHORIZATION_REQUEST_ID",
                  "authorizationRequestId": "authId"
                }
              },
              "search by RRN": {
                "value": {
                  "type": "RRN",
                  "rrn": "rrn"
                }
              },
              "search by user end to end id (NPG payment gateway specific)": {
                "value": {
                  "type": "END_TO_END_ID",
                  "endToEndId": "endToEndId"
                }
              }
            }
          }
        }
      },
      "SearchPaymentMethodRequest": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "oneOf": [
                {
                  "$ref": "#/components/schemas/SearchPaymentMethodRequestFiscalCode"
                },
                {
                  "$ref": "#/components/schemas/SearchPaymentMethodRequestEmail"
                }
              ],
              "discriminator": {
                "propertyName": "type",
                "mapping": {
                  "USER_FISCAL_CODE": "#/components/schemas/SearchPaymentMethodRequestFiscalCode",
                  "USER_EMAIL": "#/components/schemas/SearchPaymentMethodRequestEmail"
                }
              }
            },
            "examples": {
              "search by user fiscal code": {
                "value": {
                  "type": "USER_FISCAL_CODE",
                  "userFiscalCode": "user_fiscal_code"
                }
              },
              "search by user email": {
                "value": {
                  "type": "USER_EMAIL",
                  "userEmail": "test@test.it"
                }
              }
            }
          }
        }
      },
      "SearchMetricsRequest": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "$ref": "#/components/schemas/SearchMetricsRequest"
            },
            "examples": {
              "full example": {
                "value": {
                  "clientId": "client-app-123",
                  "pspId": "psp-001",
                  "paymentTypeCode": "TYPE_ABC",
                  "timeRange": {
                    "startDate": "2023-11-30T14:00:00.000Z",
                    "endDate": "2023-11-30T14:59:59.999Z"
                  }
                }
              },
              "only clientId": {
                "value": {
                  "clientId": "client-app-456",
                  "timeRange": {
                    "startDate": "2023-11-30T15:00:00.000Z",
                    "endDate": "2023-11-30T15:45:00.000Z"
                  }
                }
              },
              "only pspId": {
                "value": {
                  "pspId": "psp-xyz",
                  "timeRange": {
                    "startDate": "2023-12-01T10:00:00.000Z",
                    "endDate": "2023-12-01T10:50:00.000Z"
                  }
                }
              }
            }
          }
        }
      },
      "SearchPaymentMethodResponse": {
        "required": true,
        "content": {
          "application/json": {
            "schema": {
              "$ref": "#/components/schemas/SearchPaymentMethodResponse"
            }
          }
        }
      }
    }
  }
}
