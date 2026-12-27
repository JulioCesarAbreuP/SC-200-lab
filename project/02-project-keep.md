# project - 02-project-keep

- Captura: [assets/02-project-keep.jpeg](assets/02-project-keep.jpeg)
- Consulta: [02-project-keep.kql](02-project-keep.kql)

Documentación técnica `project-keep` en KQL (SC-200)

Conserva únicamente las columnas especificadas (`project-keep`) sin eliminar el resto del esquema manualmente, ideal para salidas limpias en triage.

Script KQL de referencia:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| project-keep TimeGenerated, Name, Url, ResultCode, DurationMs
```

Lectura SOC:
- Reduce el ruido y el tamaño de respuesta cuando solo necesitas columnas clave para correlación o exportación.
