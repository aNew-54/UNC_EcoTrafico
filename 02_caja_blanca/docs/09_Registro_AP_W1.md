# Registro y seguimiento de asuntos pendientes (`AP-01`–`AP-08` y `OPEN`) – W1

| Campo | Detalle |
|---|---|
| **Proyecto** | EcoTráfico-IoT – Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano |
| **Fase MagicGrid** | Caja Blanca – W1 (Requisitos del Sistema) |
| **Rama de trabajo** | `feature/lab4-ap` |
| **Responsable** | Alexander (`AlexanderInfante99`, Rol: Contexto) |
| **Fecha de revisión** | 28-12-2026 |
| **Entorno de modelado** | Aliot SysML v2 |
| **Salida principal** | `02_caja_blanca/data/11_registro_AP_W1.csv` |
| **Fuentes (solo lectura)** | `01_caja_negra/data/07_asuntos_abiertos_mapeo_laboratorio.csv`, `02_caja_blanca/docs/07_Auditoria_fuentes_W1.md`, `02_caja_blanca/data/08_catalogo_requisitos_W1.csv`, `02_caja_blanca/docs/08_Revision_calidad_W1.md`, `02_caja_blanca/data/09_matriz_verificacion_W1.csv`, `02_caja_blanca/data/10_trazabilidad_W1.csv` |

---

## 1. Propósito y reglas aplicadas

Este documento acompaña al registro consolidado `02_caja_blanca/data/11_registro_AP_W1.csv`, documentando el estado actual, responsable o rol decisor, fecha de revisión, requisitos afectados, impacto en verificación y acción siguiente de **`AP-01` a `AP-08`**, además de mantener visibles los **6 asuntos `OPEN` sin código `AP`** (`OPEN-03`, `OPEN-09`, `OPEN-10`, `OPEN-11`, `OPEN-12` y `OPEN-14`).

**Reglas cumplidas:**
- No se editó `01_caja_negra/data/07_asuntos_abiertos_mapeo_laboratorio.csv` ni ningún artefacto de `01_caja_negra/`.
- **No se cerró ningún `AP` ni `OPEN`:** al 28-12-2026 no existe evidencia de decisión aprobada por los interesados.
- No se inventan umbrales, plazos, unidades, políticas ni códigos `AP` adicionales.
- No se nombran componentes internos ni tecnologías de implementación.
- La analítica predictiva a 30 minutos (`OPEN-10`, `NEED-09`, `UC-07`, `FL-10`, `MOE-06`, `ET-REQ-030`) se mantiene estrictamente como **fase futura**.
- Las celdas vacías de las matrices se analizan en la Sección 4 sin rellenarlas artificialmente.

---

## 2. Resumen del estado global (28-12-2026)

| Indicador | Cantidad | Detalle |
|---|---:|---|
| `AP` de laboratorio registrados (`AP-01`–`AP-08`) | 8 | 8 `Abierto` · 0 `Cerrado` |
| `OPEN` sin código `AP` registrados | 6 | 5 de primera fase (`OPEN-03, 09, 11, 12, 14`) · 1 de fase futura (`OPEN-10`) — todos `Abierto` |
| Requisitos en `08_catalogo_requisitos_W1.csv` | 30 | 22 `Candidato` · 8 `Pendiente de validación` (`ET-REQ-014, 015, 017, 023, 026, 027, 028, 030`) |
| Requisitos en `09_matriz_verificacion_W1.csv` | 30 | **22 `Bloqueado`** · **8 `Planificado`** (`ET-REQ-001, 002, 003, 010, 013, 021, 024, 029`) |
| Alcance por fase en el catálogo W1 | 30 | 27 `Primera fase` · 2 `Primera fase condicionada` (`ET-REQ-004, 017`) · 1 `Futura` (`ET-REQ-030`) |

> **Criterio de cautela:** los 8 requisitos en estado `Planificado` dentro de `09_matriz_verificacion_W1.csv` permiten preparar el protocolo de prueba, pero **no pueden pasar a «Validado»** mientras sigan vigentes sus asuntos `AP`/`OPEN` (coherente con `08_Revision_calidad_W1.md`).

---

## 3. Alcances ampliados incorporados en W1 (`AUD-07` y derivaciones)

Respecto del mapeo base en `01_caja_negra/data/07_asuntos_abiertos_mapeo_laboratorio.csv`, el registro W1 incorpora sin alterar la fuente original las precisiones detectadas en `07_Auditoria_fuentes_W1.md` y `08_Revision_calidad_W1.md`:

- **`AP-05` (`OPEN-05`):** además del plazo máximo de notificación remota (`ET-REQ-014`), cubre el **inicio y fin exacto de la medición de `< 500 ms`** para activación local y su perfil de carga (`ET-REQ-012`).
- **`AP-06` (`OPEN-13`):** además de la ventana de coincidencia temporal de criticidad (`ET-REQ-008`), cubre el **punto y ventana de medición del conteo vehicular** (`> 25 veh/min`).
- **`AP-07` (`OPEN-07`):** además del perfil, estados de carga y punto de medición del límite de `1.5 W` (`ET-REQ-026`), cubre la **autonomía mínima sin radiación solar** (`ET-REQ-027`).
- **`AP-08` (`OPEN-08`):** además de canal, agregación y política de publicación ciudadana (`ET-REQ-004`, `ET-REQ-017`), cubre la **matriz de permisos por rol, definición de información restringida y auditoría** (`ET-REQ-009`), así como el criterio verificable de «comprensible» (`ET-REQ-004`).
- **`OPEN-12` (transversal):** agrupa las reglas de los seis estados de calidad (`ET-REQ-006`), tolerancia y punto de medición de los `5 s` (`ET-REQ-011`), formato estructurado de `FL-03` (`ET-REQ-015`), orden/duplicidad y definición de confirmación válida (`ET-REQ-020`), definición de «integridad» (`ET-REQ-022`), conservación del original (`ET-REQ-024`) y procedimiento de registro/derivación de incidencias (`ET-REQ-025`).

### Priorización sugerida para gestionar decisiones

| Prioridad de gestión | Asuntos | Motivo |
|---|---|---|
| **Alta — Lógica central y calidad transversal** | `AP-01`, `AP-04`, `AP-06`, `OPEN-12` | Bloquean las reglas centrales de `UC-02`, `UC-06`, `UC-08`, `FL-01`, `FL-03` y `FL-09`; `OPEN-12` por sí solo afecta **17 requisitos** (12 bloqueados en verificación). |
| **Alta — Despliegue, tiempos y resiliencia** | `AP-03`, `AP-02`, `AP-05`, `AP-07` | Fijan el alcance piloto (8 req.), continuidad y retención (5 req.), tiempos locales/remotos (5 req.; 4 tras depurar `ET-REQ-002`) y factibilidad energética (2 req.). |
| **Media-Alta — Gobernanza y publicación** | `AP-08`, `OPEN-11`, `OPEN-14` | Habilitan `UC-04` (condicionado), `ET-REQ-009` (acceso/auditoría), delimitación humana de desvíos y retención histórica (4 req.). |
| **Media / Diferida** | `OPEN-03`, `OPEN-09`, `OPEN-10` | `OPEN-03` valida la justificación de `CO₂ > 1000 ppm`; `OPEN-09` se resuelve al definir proveedores/contratos en etapas posteriores (`DEC-04`); `OPEN-10` pertenece exclusivamente a **fase futura**. |

---

## 4. Análisis de celdas vacías y desalineaciones detectadas (sin rellenarlas)

### 4.1. Celdas vacías legítimas en `11_registro_AP_W1.csv`

| Columna / Fila | Motivo por el que permanece vacía |
|---|---|
| `ID_AP` en `OPEN-03`, `OPEN-09`, `OPEN-10`, `OPEN-11`, `OPEN-12`, `OPEN-14` | **Legítima:** ninguno posee código `AP` en `07_asuntos_abiertos_mapeo_laboratorio.csv`. No se inventan códigos `AP-09`–`AP-14`. |
| `Evidencia_Cierre` en las 14 filas | **Legítima:** ningún asunto tiene decisión aprobada ni evidencia documental que habilite su cierre. |
| `Verificacion_Bloqueada` en `OPEN-03` | **Legítima:** su único requisito afectado (`ET-REQ-002`) figura en estado `Planificado`, no `Bloqueado`, en `09_matriz_verificacion_W1.csv`. |

### 4.2. Celdas vacías legítimas preservadas en `10_trazabilidad_W1.csv`

Se confirma que en `10_trazabilidad_W1.csv` no se rellenaron artificialmente las ausencias justificadas por Caja Negra: `ET-REQ-026` y `ET-REQ-027` (`NEED-07`, restricción sin MoE), `ET-REQ-028` (operación exterior sin flujo ni MoE), `ET-REQ-005` y `ET-REQ-018` (`AUD-05`, brecha de retorno de `FL-07` y sin MoE), `ET-REQ-009` (`AUD-04`, sin MoE de privacidad) y los requisitos de interfaz/restricción sin MoE directa (`ET-REQ-002, 010, 013, 014, 015, 016, 017, 024, 025, 029`).

### 4.3. Desalineaciones menores entre `08_catalogo_requisitos_W1.csv` y `09_matriz_verificacion_W1.csv`

| Requisito | En `08_catalogo_requisitos_W1.csv` (`Asuntos_Pendientes`) | En `09_matriz_verificacion_W1.csv` (`AP_OPEN`) | Acción sugerida al conciliar |
|---|---|---|---|
| `ET-REQ-002` | `AP-04; AP-05; OPEN-02; OPEN-03; OPEN-05; OPEN-12` | `AP-04; OPEN-03; OPEN-12` | Retirar `AP-05; OPEN-05` del catálogo (según hallazgo de Evelin en `08_Revision_calidad_W1.md`). |
| `ET-REQ-003` | `AP-03; OPEN-01; OPEN-12; OPEN-14` | `AP-03; OPEN-14` | Revisar si `OPEN-12` (reglas de calidad histórica) se incorpora también a `09_matriz`. |
| `ET-REQ-006` | `AP-04; AP-08; OPEN-02; OPEN-08; OPEN-12` | `OPEN-12` | Verificar si `AP-04` y `AP-08` deben figurar como dependencias secundarias en `09_matriz`. |
| `ET-REQ-007` | `AP-02; OPEN-06; OPEN-09; OPEN-12` | `AP-02` | Confirmar si `OPEN-09` y `OPEN-12` aplican a la prueba de retención o solo a `ET-REQ-020`. |
| `ET-REQ-008` | `AP-01; AP-03; AP-04; AP-06; OPEN-01; OPEN-02; OPEN-04; OPEN-11; OPEN-12; OPEN-13` | `AP-01; AP-04; AP-06` | Alinear referencias a `AP-03`, `OPEN-11` y `OPEN-12` tras separar congestión y criticidad. |
| `ET-REQ-010` | `AP-03; AP-04; AP-06; OPEN-01; OPEN-02; OPEN-12` | `AP-03; AP-04` | Añadir `AP-06` y `OPEN-12` si la prueba evalúa ubicación del conteo vehicular y formato de metadatos. |
| `ET-REQ-011` | `AP-03; OPEN-01; OPEN-12` | `OPEN-12` | Confirmar dependencia con `AP-03` para el perfil operacional de prueba. |
| `ET-REQ-013` | `AP-05; OPEN-05; OPEN-09; OPEN-12` | `AP-05; OPEN-09` | Alinear `OPEN-12` según reglas de `estadoCalidad`. |
| `ET-REQ-014` | `AP-05; OPEN-05; OPEN-09` | `AP-05` | Confirmar si `OPEN-09` condiciona la medición remota. |
| `ET-REQ-017` | `AP-03; AP-08; OPEN-01; OPEN-08` | `AP-08` | Confirmar dependencia con `AP-03` (zona/corredor piloto). |
| `ET-REQ-018` | `AP-02; OPEN-06` | `OPEN-06` | Unificar notación (`AP-02; OPEN-06`). |
| `ET-REQ-019` | `AP-02; OPEN-06; OPEN-09; OPEN-12` | `OPEN-09` | Alinear `AP-02` y `OPEN-12` (confirmación de entrega/sincronización). |
| `ET-REQ-020` | `AP-02; OPEN-06; OPEN-09; OPEN-12` | `AP-02; OPEN-12` | Confirmar si `OPEN-09` aplica al restablecimiento del enlace. |
| `ET-REQ-021` | `AP-05; OPEN-09` | `OPEN-09` | Verificar si `AP-05` aplica solo a `ET-REQ-012`/`014` o también a la operación sin conexión. |
| `ET-REQ-022` | `AP-04; OPEN-02; OPEN-12` | `OPEN-12` | Evaluar inclusión de `AP-04` (escala de validez). |
| `ET-REQ-023` | `OPEN-12; OPEN-14` | `OPEN-14` | Confirmar si `OPEN-12` aplica a los metadatos conservados. |
| `ET-REQ-030` | `OPEN-10; OPEN-12; OPEN-14` | `OPEN-10` | Mantener visible que `OPEN-12` y `OPEN-14` condicionan los datos históricos exportables en fase futura. |