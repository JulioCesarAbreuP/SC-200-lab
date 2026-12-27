# summarize - 01-summarize-global

- Captura: [assets/01-summarize-global.jpeg](assets/01-summarize-global.jpeg)
- Consulta: [01-summarize-global.kql](01-summarize-global.kql)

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

<!-- module-summary: 3 md, 3 kql, 3 assets -->
