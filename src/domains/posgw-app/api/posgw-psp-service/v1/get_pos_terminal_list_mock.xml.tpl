<policies>
  <inbound>
    <base />
    <set-variable name="fiscalCode" value="@(context.Request.Body.As<JObject>(preserveContent: true)?["creditorInstitution"]?["fiscalCode"]?.ToString())" />
    <choose>
      <when condition="@(context.Variables.GetValueOrDefault<string>("fiscalCode") == "77777777771")">
        <!-- empty terminal list -->
        <return-response>
          <set-status code="200" reason="OK" />
          <set-header name="Content-Type" exists-action="override">
            <value>application/json</value>
          </set-header>
          <set-body>{ "terminals": [] }</set-body>
        </return-response>
      </when>
      <when condition="@(context.Variables.GetValueOrDefault<string>("fiscalCode") == "77777777772")">
        <!-- 500 internal server error -->
        <return-response>
          <set-status code="500" reason="Internal Server Error" />
          <set-header name="Content-Type" exists-action="override">
            <value>application/problem+json</value>
          </set-header>
          <set-body>{ "status": 500, "detail": "Internal server error" }</set-body>
        </return-response>
      </when>
      <otherwise>
        <!-- same terminals as psp-service-mock on posgw-local -->
        <return-response>
          <set-status code="200" reason="OK" />
          <set-header name="Content-Type" exists-action="override">
            <value>application/json</value>
          </set-header>
          <set-body>
          {
            "terminals": [
              { "id": "POS00001", "description": "POS Sportello 01 - Principale", "status": "AVAILABLE" },
              { "id": "POS00002", "description": "POS Sportello 02 - Backup", "status": "UNAVAILABLE", "statusCode": "S0002" },
              { "id": "POS00003", "description": "POS Sportello 03", "status": "MAINTENANCE", "statusCode": "S0003" }
            ]
          }
          </set-body>
        </return-response>
      </otherwise>
    </choose>
  </inbound>
  <outbound>
    <base />
  </outbound>
  <backend>
    <base />
  </backend>
  <on-error>
    <base />
  </on-error>
</policies>
