# SC-200 Lab & KQL Portfolio

Repositorio de práctica para **Microsoft Security Operations Analyst (SC-200)** enfocado en operaciones SOC, KQL y documentación reproducible.

## Alcance y supuestos

- **Entorno y fuentes:** Parte de consultas validadas en Log Analytics Demo (`AppRequests`) y ejemplos adaptados a esquemas de Microsoft Sentinel / Defender XDR (`SigninLogs`, `DeviceProcessEvents`, `SecurityAlert`, `AuditLogs`, `CommonSecurityLog`). Los nombres de columnas pueden variar según conectores o versiones de tabla.
- **Datos y privacidad:** Las capturas en `assets/` corresponden a prácticas de laboratorio/demo sin datos reales de clientes ni secretos.
- **Limitaciones conocidas:** Las consultas `join` sobre tablas SOC son casos de referencia pendientes de validación en un workspace con dichos conectores activos (no sustituyen reglas analíticas testeadas en producción).

## Estructura

- `00-referencia/`: fichas conceptuales y tablas clave SOC.
- Carpetas de operadores (`where`, `project`, `extend`, `summarize`, `order-by`, `take`, `union`, `join`): archivos `.kql`, documentación `.md` y evidencias en `assets/`.
- `scripts/` y `.github/workflows/`: verificación de paridad y CI.

## Módulos

- [00-referencia](./00-referencia/)
- [extend](./extend/)
- [join](./join/)
- [order-by](./order-by/)
- [project](./project/)
- [summarize](./summarize/)
- [take](./take/)
- [union](./union/)
- [where](./where/)
