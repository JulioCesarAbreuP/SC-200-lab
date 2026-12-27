# extend - 02-extend-multiple

- Captura: [assets/02-extend-multiple.jpeg](assets/02-extend-multiple.jpeg)
- Consulta: [02-extend-multiple.kql](02-extend-multiple.kql)

Documentación técnica extend en KQL (SC-200)

Añade una columna calculada por fila sin colapsar ni agrupar registros.

Script KQL de referencia:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| extend EsError = ResultCode != "200"
```

Lectura SOC:
- A diferencia de summarize, preserva la granularidad evento a evento para correlación.
