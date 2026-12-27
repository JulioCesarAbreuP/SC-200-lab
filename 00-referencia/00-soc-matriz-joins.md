# 00-referencia - 00-soc-matriz-joins

Matriz de decisión para variantes de `join` en operaciones SOC (**SC-200**), alineada con los casos de `../join/`.

| Variante | Caso SOC del repo | Clave habitual | Riesgo principal | Control recomendado |
| :--- | :--- | :--- | :--- | :--- |
| `inner` | Fallo de login + éxito posterior | `UserPrincipalName`, `IPAddress` | Explosión `1:N` y ruido por reintentos | Agregar (`summarize`) en ambos lados antes del cruce |
| `leftsemi` | Procesos en hosts con alerta activa | `DeviceId` | Filtrar sin contexto del lado derecho | Usar `distinct` en la tabla de alertas |
| `rightsemi` | Alertas con rastro de red saliente | `DeviceId` | Perder alertas sin telemetría de red | Acotar `TimeGenerated` en ambas fuentes |
| `leftanti` | Cuentas sin MFA en auditoría reciente | `UserPrincipalName` | Falsos negativos por nulos o mayúsculas | Normalizar con `tolower`/`tostring` y `isnotempty` |
| `rightanti` | Eventos de firewall fuera de inventario | `DeviceName` / `Computer` | Desfase horario entre conectores | Revisar ventana temporal y alias de host |
| `leftouter` | Incidentes con su telemetría de alertas | `IncidentName` / `SystemAlertId` | Nulos en columnas derechas | Manejar vacíos con `coalesce` |
| `rightouter` | Auditoría IAM frente a cambios aprobados | `CorrelationId` | Duplicados por eventos múltiples | Agrupar o deduplicar antes del `join` |
| `fullouter` | Reconciliación de identidades | `UserPrincipalName` | Columnas duplicadas (`*1`) y alto coste | Proyectar explícitamente y limitar rango |

## Reglas rápidas

- Filtra `TimeGenerated` en **ambas** tablas antes de cruzar.
- Prefiere `leftsemi`/`leftanti` frente a `inner`/`leftouter` cuando solo necesites validar existencia o ausencia.
- Revisa `verify-parity.ps1` si decides mantener paridad estricta de `assets/` en `00-referencia/`.

Script KQL de referencia:
```kql
// Ficha de referencia SC-200 - Matriz de joins en SOC (no es una consulta unica ejecutable)
// Ver casos concretos en ../join/01-join-inner.kql .. ../join/08-join-fullouter.kql
```
