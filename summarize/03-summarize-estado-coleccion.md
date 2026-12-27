# summarize - 03-summarize-estado-coleccion

- Captura: [assets/03-summarize-estado-coleccion.jpeg](assets/03-summarize-estado-coleccion.jpeg)
- Consulta: [03-summarize-estado-coleccion.kql](03-summarize-estado-coleccion.kql)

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
