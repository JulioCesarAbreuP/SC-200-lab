# 00-referencia - 00-kql-rendimiento-y-filtros

Guía rápida de rendimiento y filtrado en KQL para operaciones SOC (**SC-200**).

## 1. Orden recomendado de cláusulas

1. **Ventana temporal primero:** `where TimeGenerated > ago(24h)` (o `between`).
2. **Filtros selectivos e indexados:** `==`, `in~`, `has` antes que `contains` o expresiones regulares.
3. **Proyección temprana:** `project` / `project-keep` para descartar columnas innecesarias antes de cruzar.
4. **Reducción antes de cruzar:** `summarize` o `distinct` en la tabla derecha antes de un `join`.

## 2. Operadores de texto y comparación

| Operador | Uso SOC | Sensible a mayúsculas | Rendimiento |
| :--- | :--- | :--- | :--- |
| `==` | Coincidencia exacta (`ResultCode`, `FileName`) | Sí | Alto |
| `=~` | Coincidencia exacta ignorando mayúsculas | No | Alto |
| `in~` | Lista de valores (binarios, IPs, usuarios) | No | Alto |
| `has` | Palabra o token completo (`-enc`, `mimikatz`) | No | Alto (usa índice) |
| `contains` | Subcadena arbitraria dentro de un campo | No | Medio/Bajo |
| `matches regex` | Patrones complejos (OFUSCACIÓN, rutas) | Sí | Bajo (usar al final) |

## 3. `join` vs `union`

- **`join`:** une columnas horizontalmente por una clave común. Riesgo de explosión `1:N` si no deduplicas.
- **`union`:** apila filas verticalmente de varias tablas o subconjuntos. Usa `isfuzzy=true` cuando las columnas no coincidan exactamente y `withsource=` para conservar el origen.

Script KQL de referencia:
```kql
// Patron de rendimiento KQL (SC-200): filtrar tiempo y terminos indexados primero
DeviceProcessEvents
| where TimeGenerated > ago(24h)
| where FileName in~ ("powershell.exe", "cmd.exe", "mshta.exe")
| where ProcessCommandLine has "-enc" or ProcessCommandLine has "FromBase64String"
| project TimeGenerated, DeviceName, AccountName, FileName, ProcessCommandLine
| summarize ExecCount = count() by DeviceName, AccountName, FileName
```
