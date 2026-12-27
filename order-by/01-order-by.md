# order-by - 01-order-by

- Captura: [assets/01-order-by.jpeg](assets/01-order-by.jpeg)
- Consulta: [01-order-by.kql](01-order-by.kql)

Documentación técnica order by en KQL (SC-200)

Ordena los resultados de forma ascendente o descendente por una o más columnas (alias: sort by).

Script KQL:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| where ResultCode != "200"
| order by DurationMs desc, TimeGenerated desc
| take 25
```

Lectura SOC:
- A diferencia de take solo, garantiza orden determinista para priorizar latencias extremas o empates.

<!-- module-summary: 2 md, 2 kql, 2 assets -->
