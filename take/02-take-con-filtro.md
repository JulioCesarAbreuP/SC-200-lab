# take - 02-take-con-filtro

- Captura: [assets/02-take-con-filtro.jpeg](assets/02-take-con-filtro.jpeg)
- Consulta: [02-take-con-filtro.kql](02-take-con-filtro.kql)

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
