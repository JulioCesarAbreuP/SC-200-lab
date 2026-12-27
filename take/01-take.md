# take - 01-take

- Captura: [assets/01-take.jpeg](assets/01-take.jpeg)
- Consulta: [01-take.kql](01-take.kql)

Documentación técnica take en KQL (SC-200)

Devuelve una muestra rápida y no determinista de N filas para inspección inicial del esquema y valores.

Script KQL:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| take 20
```

Lectura SOC:
- Equivalente a limit. Úsalo para explorar campos sin el coste de ordenar toda la tabla.

<!-- module-summary: 2 md, 2 kql, 2 assets -->
