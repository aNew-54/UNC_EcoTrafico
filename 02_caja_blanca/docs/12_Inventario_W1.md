# Inventario y revisión cruzada de artefactos W1

| Campo | Detalle |
|---|---|
| **Proyecto** | EcoTráfico-IoT – Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano |
| **Fase MagicGrid** | Caja Blanca – W1 (Requisitos del Sistema) |
| **Issue** | #10 `[W1] Revisión cruzada, README, inventario y Pull Request final` |
| **Rama de trabajo** | `feature/lab4-requisitos-w1` |
| **Responsable** | Brayam (`aNew-54`, Rol: Modelo e integración) |
| **Fecha** | 28-12-2026 |
| **Entorno de modelado** | Aliot SysML v2 |
| **Línea base** | `01_caja_negra/` (no se modifica) |

Las rutas de este documento son relativas a `02_caja_blanca/`. Este inventario no cambia el contenido de ningún artefacto: solo lo lista y registra el resultado de la revisión cruzada de IDs.

## 1. Inventario de artefactos

| Artefacto | Archivo | Contenido | Issue / PR | Responsable |
|---|---|---|---|---|
| Auditoría de fuentes B1–B4 | `docs/07_Auditoria_fuentes_W1.md` | Hallazgos y brechas de la Caja Negra antes de redactar requisitos | #1 / PR #11 | Alexander, Jackeline |
| Catálogo de requisitos | `data/08_catalogo_requisitos_W1.csv` | `ET-REQ-001`–`ET-REQ-030` (30 requisitos) | #2 / PR #12 (001–009), #3 / PR #13 (010–030) | Jackeline, Alexander |
| Revisión de calidad | `docs/08_Revision_calidad_W1.md` | Matriz de calidad y hallazgos por requisito | #4 / PR #14 | Evelin |
| Matriz de verificación | `data/09_matriz_verificacion_W1.csv` | Método, condiciones, criterio, evidencia, estado y AP/OPEN de los 30 requisitos | #5 / PR #15 | Evelin |
| Trazabilidad NEED–UC–FL–REQ–MoE | `data/10_trazabilidad_W1.csv` | Traza de los 30 requisitos a necesidades, casos de uso, flujos y MoE | #6 / PR #16 | Jackeline |
| Registro de asuntos pendientes | `data/11_registro_AP_W1.csv`, `docs/09_Registro_AP_W1.md` | `AP-01`–`AP-08` y 6 `OPEN` sin código AP; todos abiertos | #7 / PR #18 | Alexander |
| Modelo SysML v2 W1 | `model/sysml/EcoTrafico_W1.sysml` | Paquete `EcoTrafico_W1`: 30 requisitos, 18 conexiones de derivación (NEED y MoE), 8 dependencias a UC, 30 casos de verificación y 2 vistas | #8 / PR #17 | Brayam |
| Vista de requisitos | `docs/views/EcoTrafico_W1_Requisitos.svg` | `vistaRequisitosW1` exportada desde Aliot | #8 / PR #17 | Brayam |
| Vista de verificación | `docs/views/EcoTrafico_W1_Verificacion.svg` | `vistaVerificacionW1` exportada desde Aliot (30 relaciones `verify`) | #8 / PR #17 | Brayam |
| Registro de validación | `evidence/10_Registro_validacion_W1.md` | Validación en Aliot 0.64.4: 0 errores y 0 advertencias | #9 / PR #19 | Evelin |
| Exportación Grid View de requisitos | `evidence/EcoTrafico_W1.csv` | 30 requisitos con atributos y metadatos | #9 / PR #19 | Evelin |
| Matriz Dependency (REQ → UC) | `evidence/EcoTrafico_matriz_dependency_W1.csv` | 30 filas × 8 casos de uso, 38 marcas | #9 / PR #19 | Evelin |
| Matriz Verify (REQ → VC) | `evidence/EcoTrafico_matriz_verify_W1.csv` | 30 × 30, una marca por requisito | #9 / PR #19 | Evelin |
| Capturas de Aliot | `evidence/01_modelo.png`, `01b_diagrama_EcoTrafico_W1.png`, `02_diagnosticos.png`, `03_grid_requisitos.png`, `04_matriz_dependency.png`, `05_matriz_verify.png` | Modelo abierto, diagnósticos y vistas de Grid View | #9 / PR #19 | Evelin |
| Inventario y revisión cruzada | `docs/12_Inventario_W1.md` | Este documento | #10 | Brayam |

### Resumen del catálogo

| Atributo | Valores |
|---|---|
| Tipo | Funcional 9, Interfaz 9, Restricción 5, Rendimiento/Tiempo 3, Calidad 2, Funcional / Restricción 1, Seguridad / Restricción 1 |
| Prioridad | Alta 19, Media 11 |
| Estado | Candidato 22, Pendiente de validación 8 |
| Fase | Primera fase 27, Primera fase condicionada 2, Futura 1 (`ET-REQ-030`) |
| Verificación (`09`) | Prueba 18, Demostración 8, Inspección 4; Planificado 8, Bloqueado 22 |

## 2. Revisión cruzada de IDs

Se compararon, requisito por requisito, el catálogo (`08`), la matriz de verificación (`09`), la trazabilidad (`10`), el registro AP (`11`), el modelo `EcoTrafico_W1.sysml`, las tres exportaciones CSV de Grid View y las dos vistas SVG.

### 2.1. Coincidencias

| Comprobación | Resultado |
|---|---|
| Conjunto de IDs `ET-REQ-001`–`030` en `08`, `09`, `10`, modelo (nombre corto y `@TrazaW1`), Grid View, matriz Dependency, matriz Verify y las dos vistas SVG | Los mismos 30 IDs en todos; ninguno falta ni sobra |
| Nombre del requisito en el modelo frente a Grid View, matriz Dependency y matriz Verify | Iguales |
| Casos de verificación `VC-001`–`030` | Cada `VC-nnn` verifica solo `ET-REQ-nnn`; matriz Verify con la diagonal completa (30/30) |
| Tipo, prioridad, fuentes, fase, estado y asuntos pendientes: catálogo frente a `@TrazaW1` del modelo y Grid View | Iguales en los 30 requisitos |
| Texto del requisito: catálogo frente a `doc` del modelo y columna `Doc` de Grid View | Iguales. En Grid View, Aliot agrega al final la documentación heredada del tipo (`From RequisitoFuncional: …`) |
| NEED: catálogo frente a `10` y conexiones de derivación del modelo | Iguales (41 marcas) |
| UC: catálogo frente a `10`, dependencias del modelo y matriz Dependency | Iguales (38 marcas) |
| MoE: catálogo frente a `10` y conexiones de derivación del modelo | Iguales (18 marcas) |
| Fase: catálogo frente a `10` | Igual |
| Método, condiciones, criterio, evidencia, estado y AP/OPEN: `09` frente a `@VerificationMethod` y `@CriterioVerificacion` del modelo | Iguales |
| AP del catálogo frente a `Requisitos_Afectados` de `11` y `@Issue` del modelo | Iguales |
| Estado `Bloqueado` en `09` frente a `Verificacion_Bloqueada` en `11` | Iguales (22 requisitos) |
| IDs citados en `docs/` y `evidence/` | Todos existen en el catálogo |

### 2.2. Diferencias encontradas (no se corrigen en este PR)

Estas diferencias están en contenido de otros integrantes. Se registran para que cada responsable decida; no se editaron.

| # | Diferencia | Archivos | Responsable |
|---|---|---|---|
| D-01 | `ET-REQ-026` y `ET-REQ-027`: `10` traza `FL-07`, pero el catálogo no lo lista en sus fuentes. El modelo sigue al catálogo (los flujos se guardan como texto en `@TrazaW1`). | `data/08_catalogo_requisitos_W1.csv` (filas 010–030), `data/10_trazabilidad_W1.csv` | Alexander (catálogo 010–030), Jackeline (trazabilidad) |
| D-02 | En 17 requisitos, la columna `AP_OPEN` de `09` lista menos asuntos que `Asuntos_Pendientes` del catálogo, aun tomando cada `OPEN` con código AP como su AP equivalente: 002, 003, 006, 007, 008, 010, 011, 012, 013, 014, 017, 019, 020, 021, 022, 023 y 030. `09` nunca lista un asunto que el catálogo no tenga. | `data/09_matriz_verificacion_W1.csv`, `data/08_catalogo_requisitos_W1.csv` | Evelin (`09`), Jackeline y Alexander (catálogo) |

Sobre D-02: la sección 4.3 de `docs/09_Registro_AP_W1.md` ya registra estas desalineaciones con una acción sugerida por requisito. Le falta `ET-REQ-012` (el catálogo lista `OPEN-12` y `09` solo `AP-05`), y en `ET-REQ-018` la diferencia es solo de notación (`AP-02` y `OPEN-06` son el mismo asunto). La acción sugerida para `ET-REQ-002` (retirar `AP-05` y `OPEN-05` del catálogo) coincide con el hallazgo de `docs/08_Revision_calidad_W1.md` y sigue pendiente.

## 3. Celdas vacías y relaciones ausentes (no se rellenan)

| Dónde | Celdas vacías | Motivo registrado |
|---|---|---|
| `10`, columna `MoE` | 16 requisitos con «sin relación demostrada»: 002, 005, 009, 010, 013–018 y 024–029 | Ninguna MoE de B4 los respalda; ver `Justificacion_o_Brecha` en `10` |
| `10`, columna `Flujos_FL` | `ET-REQ-028` | Operación exterior sin flujo ni MoE en la Caja Negra |
| `11`, columna `ID_AP` | `OPEN-03`, `OPEN-09`, `OPEN-10`, `OPEN-11`, `OPEN-12`, `OPEN-14` | No tienen código AP en `01_caja_negra/data/07_asuntos_abiertos_mapeo_laboratorio.csv` |
| `11`, columna `Evidencia_Cierre` | Las 14 filas | Ningún asunto tiene decisión aprobada |
| Modelo | Sin relaciones `satisfy` | La arquitectura se desarrolla en W2/W3 |
| Exportaciones | Sin matriz de derivación | Grid View de Aliot 0.64.4 no ofrece `#derivation connection` (ver `evidence/10_Registro_validacion_W1.md`) |

## 4. Asuntos abiertos

Los 8 asuntos `AP-01`–`AP-08` y los 6 `OPEN` sin código AP siguen abiertos. Condicionan 22 verificaciones en estado `Bloqueado`. El detalle está en `data/11_registro_AP_W1.csv` y `docs/09_Registro_AP_W1.md`.
