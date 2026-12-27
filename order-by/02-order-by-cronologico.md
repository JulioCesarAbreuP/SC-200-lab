# order-by - 02-order-by-cronologico

- Captura: [assets/02-order-by-cronologico.jpeg](assets/02-order-by-cronologico.jpeg)
- Consulta: [02-order-by-cronologico.kql](02-order-by-cronologico.kql)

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
