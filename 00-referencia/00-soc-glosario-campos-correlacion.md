# 00-referencia - 00-soc-glosario-campos-correlacion

Glosario de campos de correlación y trampas de esquema para **SC-200**.

| Campo / Familia | Tablas frecuentes | Trampa habitual | Buenas prácticas |
| :--- | :--- | :--- | :--- |
| `DeviceId` / `Computer` | `DeviceProcessEvents`, `SecurityAlert`, `Heartbeat` | Alias distintos entre conectores | Mapear explícitamente en `project` o ``/`` |
| `UserPrincipalName` / `AccountUpn` | `SigninLogs`, `IdentityInfo`, `AuditLogs` | Mayúsculas y espacios residuales | Aplicar `tolower(trim(...))` y `isnotempty` |
| `CorrelationId` | `AuditLogs`, `SigninLogs` | No siempre es único en flujos largos | Combinar con ventana temporal y `summarize` |
| `SystemAlertId` / `IncidentName` | `SecurityAlert`, `SecurityIncident` | Desfase o ausencia en incidentes huérfanos | Usar `leftouter` + `coalesce` |
| `RemoteIP` / `IPAddress` | `DeviceNetworkEvents`, `SigninLogs` | IPv6, NAT o rangos internos | Validar `RemoteIPType` o `ipv4_is_in_range` |
| `InitiatingProcess*` | `Device*Events` | Confundir proceso padre con comando final | Revisar `FolderPath` y `AccountSid` en conjunto |

## Reglas de normalización

- Convierte campos `dynamic` con `tostring(...)` antes de filtrar o unir.
- Descarta claves vacías o nulas antes de un `join` para evitar cruces espurios.
- Documenta siempre la suposición de zona horaria (UTC en Log Analytics).

Script KQL de referencia:
```kql
// Normalizacion tipica de claves antes de correlacionar en SOC (SC-200)
let SigninKeys = SigninLogs
| where TimeGenerated > ago(24h)
| where isnotempty(UserPrincipalName)
| extend KeyUser = tolower(trim(" ", tostring(UserPrincipalName)))
| distinct KeyUser, IPAddress;
AuditLogs
| where TimeGenerated > ago(24h)
| extend KeyUser = tolower(trim(" ", tostring(InitiatedBy.user.userPrincipalName)))
| where isnotempty(KeyUser)
| join kind=leftouter SigninKeys on KeyUser
```
