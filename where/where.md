# where - where

- Captura: [assets/where.jpeg](assets/where.jpeg)
- Consulta: [where.kql](where.kql)

MODULO: Where
ARCHIVO: 01-where-filtros
CAPTURA: where.jpeg
ENTORNO: Azure Log Analytics (Demo) | Tabla: AppRequests (UTC+00:00)
OBJETIVO_SOC: Aislar ráfagas de errores no-200 sobre rutas de login excluyendo loopback.

KQL_EJECUTADO:
```kql
AppRequests
| where TimeGenerated > ago(24h)
| where ResultCode != "200"
| where Name has "login"
| where ClientIP != "127.0.0.1" and ClientIP != "::1"
| project TimeGenerated, Name, ResultCode, ClientIP, DurationMs
| take 10
```

RESULTADO:
- Filas: 1 - 8 of 10 | Duración: 0s 949ms
- Hallazgos: 404 repetidos en rutas de login desde 0.0.0.0 en ~1,2 s.

MARCOS_ROJOS:
- [1] Tabla y filtro temporal -> acota ventana de 24 h antes de filtrar.
- [2] ResultCode != "200" -> descarta respuestas correctas.
- [3] Name has "login" -> búsqueda indexada sobre endpoints de autenticación.
- [4] Exclusión loopback -> elimina 127.0.0.1 y ::1.
- [5] project + take 10 -> reduce ancho de salida y muestra acotada.
- [6] Ráfaga en ~1,2 s -> patrón compatible con escaneo o fuerza bruta.
- [7] Códigos 404 -> confirma rutas inexistentes / reconocimiento.

<!-- module-summary: 1 md, 1 kql, 1 assets -->
