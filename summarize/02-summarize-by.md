# summarize - 02-summarize-by

- Captura: [assets/02-summarize-by.jpeg](assets/02-summarize-by.jpeg)
- Consulta: [02-summarize-by.kql](02-summarize-by.kql)

Documentación técnica summarize global en KQL (SC-200)

Sintetiza toda la tabla en una fila con métricas agregadas sin cláusula by.

Script KQL de referencia:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| summarize TotalEventos = count(), PaisesUnicos = dcount(ClientCountryOrRegion)
```

Lectura SOC:
- Sirve para KPIs ejecutivos o validación rápida de ingesta.
