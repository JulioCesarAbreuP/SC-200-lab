# project - 01-project-away

- Captura: [assets/01-project-away.jpeg](assets/01-project-away.jpeg)
- Consulta: [01-project-away.kql](01-project-away.kql)

Documentación técnica project y project-away en KQL (SC-200)

Selecciona columnas explícitas (project) o excluye campos no deseados (project-away) para limpiar el esquema de salida.

Script KQL de referencia:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| project-away Id, Source, Url
```

Lectura SOC:
- Útil para reducir ruido en paneles o exportaciones de triage sin perder el contexto temporal.

<!-- module-summary: 2 md, 2 kql, 2 assets -->
