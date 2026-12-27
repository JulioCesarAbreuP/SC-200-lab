# union - 02-union-withsource

- Captura: [assets/02-union-withsource.jpeg](assets/02-union-withsource.jpeg)
- Consulta: [02-union-withsource.kql](02-union-withsource.kql)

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
