# union - 02-union-withsource

Combina `Fallos500` y `Fallos404` sobre `AppRequests` conservando el origen en `OrigenTabla` mediante `withsource` e `isfuzzy=true`.

![02-union-withsource](assets/02-union-withsource.jpeg)

Script KQL de referencia:
```kql
// 02-union-withsource
let Fallos500 = AppRequests
| where TimeGenerated > ago(24h)
| where ResultCode == "500";
let Fallos404 = AppRequests
| where TimeGenerated > ago(24h)
| where ResultCode == "404";
union withsource=OrigenTabla isfuzzy=true Fallos500, Fallos404
| summarize Total = count() by OrigenTabla, ClientCountryOrRegion
```
