# union - 01-union

- Captura: [assets/01-union.jpeg](assets/01-union.jpeg)
- Consulta: [01-union.kql](01-union.kql)

Documentación técnica union en KQL (SC-200)

Concatena filas de dos o más tablas o subconjuntos de forma vertical.

Script KQL:
```kql
let Err500 = AppRequests | where TimeGenerated > ago(24h) | where ResultCode == "500";
let Err403 = AppRequests | where TimeGenerated > ago(24h) | where ResultCode == "403";
union isfuzzy=true Err500, Err403
| summarize Total = count() by ResultCode, ClientCountryOrRegion
```

Lectura SOC:
- Usa isfuzzy=true cuando las fuentes puedan no compartir exactamente las mismas columnas.

<!-- module-summary: 2 md, 2 kql, 2 assets -->
