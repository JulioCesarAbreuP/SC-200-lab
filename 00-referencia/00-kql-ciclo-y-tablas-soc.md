# 00-referencia - 00-kql-ciclo-y-tablas-soc

- Captura: [assets/00-kql-ciclo-y-tablas-soc.jpeg](assets/00-kql-ciclo-y-tablas-soc.jpeg)
- Consulta: [00-kql-ciclo-y-tablas-soc.kql](00-kql-ciclo-y-tablas-soc.kql)

TITULO: Ciclo de consultas KQL y tablas base SOC
MODULO: 00-Referencia / SC-200
ARCHIVO: 00-kql-ciclo-y-tablas-soc
CAPTURA: 00-kql-ciclo-y-tablas-soc.jpeg
ENTORNO: Azure Log Analytics / Microsoft Sentinel / Defender XDR (SC-200)
OBJETIVO_SOC: Referencia rapida del flujo logico KQL (6 etapas) y tablas/columnas esenciales para triage y hunting.

FLUJO_LOGICO_KQL:
1. Origen / union (tabla, union isfuzzy=true)
2. Filtro temporal y de filas (where TimeGenerated > ago(...))
3. Proyeccion y calculo (project, extend)
4. Agregacion (summarize ... by)
5. Ordenacion (order by)
6. Acotacion (take / limit / top)

TABLAS_CLAVE_SOC:
- AppRequests, SigninLogs, AuditLogs, DeviceProcessEvents, DeviceNetworkEvents, SecurityEvent, CommonSecurityLog, Heartbeat (pivote comun: TimeGenerated).

DIFERENCIA_SINTAXIS:
- Log Analytics / Sentinel: SigninLogs, AuditLogs, CommonSecurityLog; filtro habitual con TimeGenerated > ago(24h).
- Advanced Hunting / Defender XDR: DeviceProcessEvents, DeviceNetworkEvents, IdentityLogonEvents; filtro habitual con Timestamp > ago(24h).

ENTREVISTA_SOC:
- Que detecta: patrones anómalos de acceso, errores de autenticacion o actividad de proceso/red correlacionada por tiempo.
- Falso positivo habitual: escaneos de vulnerabilidad autorizados, balanceadores, monitores sinteticos o tareas automatizadas.
- Contencion minima viable: bloquear IP/usuario origen o aislar el host afectado y validar con logs de identidad/endpoint.

MARCOS_ROJOS:
- [1] Bloque izquierdo -> orden de tuberia KQL y poda temprana.
- [2] Bloque derecho -> tablas base, campos criticos y eje TimeGenerated.
- [3] Franja inferior -> reglas de rendimiento y triage SOC.

<!-- module-summary: 5 md, 5 kql, 2 assets -->
