# posgw PSP service mock (DEV only)

On DEV `getPosTerminalList` is answered by an operation policy with hardcoded responses
(`get_pos_terminal_list_mock.xml.tpl`), because `pagopa-posgw-psp-service` is not deployed yet.
UAT and PROD forward to the real backend. Remove the mock once the service is deployed on DEV.

### Mocked api responses and input trigger

| api path            | mocked response                                         | trigger input                                   |
|---------------------|---------------------------------------------------------|-------------------------------------------------|
| POST /pos/terminals | OK - empty terminal list                                | creditorInstitution.fiscalCode == "77777777771" |
| POST /pos/terminals | KO - 500                                                | creditorInstitution.fiscalCode == "77777777772" |
| POST /pos/terminals | OK - 3 terminals (same as posgw-local psp-service-mock) | any other value                                 |
