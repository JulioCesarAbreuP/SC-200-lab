# join - 08-join-fullouter

- Captura: [assets/08-join-fullouter.jpeg](assets/08-join-fullouter.jpeg)
- Consulta: [08-join-fullouter.kql](08-join-fullouter.kql)

MODULO: Join
ARCHIVO: 01-join-inner
CAPTURA: 01-join-inner.jpeg
ENTORNO: Azure Log Analytics (Demo) | KQL
OBJETIVO_SOC: Intersección exacta entre dos conjuntos.

RIESGOS_Y_CONTROLES:
- Descarta eventos sin pareja; duplica si hay 1:N.
- Verificar unicidad de clave, TimeGenerated y nulos antes de agregar.

MARCOS_ROJOS:
- [1] Clave de cruce; [2] Filas coincidentes; [3] Conteo resultante.

> **Nota de trazabilidad:** La captura en ssets/ corresponde a la evidencia inicial de laboratorio (Log Analytics Demo). La consulta .kql está adaptada a esquemas SOC de Microsoft Sentinel / Defender XDR.
