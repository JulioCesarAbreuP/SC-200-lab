# extend - 01-extend-simple

- Captura: [assets/01-extend-simple.jpeg](assets/01-extend-simple.jpeg)
- Consulta: [01-extend-simple.kql](01-extend-simple.kql)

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

<!-- module-summary: 2 md, 2 kql, 2 assets -->
