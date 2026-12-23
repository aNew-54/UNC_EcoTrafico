# Auditoría de fuentes de Caja Negra (B1–B4) – Entrada a W1

| Campo | Detalle |
|---|---|
| **Proyecto** | EcoTráfico-IoT – Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano |
| **Fase MagicGrid** | Caja Blanca – W1 (Requisitos del Sistema) |
| **Actividad / Issue** | Actividad 1 del Laboratorio 04 – Issue #1: `[W1] Auditar las fuentes B1–B4` |
| **Rama de trabajo** | `feature/lab4-auditoria` |
| **Responsables** | Alexander (`AlexanderInfante99`, principal); Jackeline (`CatLiss1120`, apoyo/revisión) |
| **Fecha** | 23-12-2026 |
| **Entorno de modelado** | Aliot SysML v2 |
| **Línea base auditada** | `01_caja_negra/` (consolidación v1.0, solo lectura; sin modificaciones) |

---

## 1. Propósito, alcance y reglas aplicadas

Este documento audita los artefactos consolidados de Caja Negra (`B1` a `B4`, escenarios, matrices y el modelo `01_caja_negra/model/sysml/EcoTrafico_CajaNegra-v2.sysml`) **antes de redactar requisitos W1**. Su objetivo es verificar la trazabilidad de origen, identificar hallazgos candidatos que puedan derivar en requisitos (`ET-REQ-xxx`) y dejar registradas las brechas, inconsistencias documentales, celdas vacías y asuntos pendientes sin resolverlos por suposición.

**Reglas de alcance cumplidas:**
- No se modifica ningún archivo dentro de `01_caja_negra/`.
- No se redactan aún requisitos `ET-REQ-xxx` (se abordarán en los Issues #2 y #3).
- No se nombran componentes internos, hardware ni tecnologías de implementación.
- No se inventan umbrales, plazos, unidades ni políticas pendientes de los asuntos abiertos (`AP-01`–`AP-08` / `OPEN-01`–`OPEN-14`).
- La analítica predictiva a 30 minutos (`NEED-09`, `UC-07`, `FL-10`, `FL-11`, `MOE-06`) se mantiene estrictamente como evolución futura.
- Las celdas vacías de las matrices se analizan en la Sección 4 sin rellenarlas artificialmente.

### Inventario base verificado

| Bloque | Artefacto auditado | Cantidad / elementos |
|---|---|---|
| **B1** | `01_interesados_necesidades_B1.csv`, `01b_necesidades_B1.csv` | 11 interesados (`STK-01`–`STK-11`) y 11 necesidades (`NEED-01`–`NEED-11`) |
| **B2** | `02_casos_uso_B2.csv`, `02b_actores_B2.csv`, `02_Escenarios_B2.md` | 8 casos de uso (`UC-01`–`UC-08`) y 11 actores/entidades (`ACT-01`–`ACT-11`) |
| **B3** | `03_flujos_contexto_B3.csv`, `03b_elementos_contexto_B3.csv` | 11 flujos de contexto (`FL-01`–`FL-11`) y 13 elementos (`CTX-01`–`CTX-13`) |
| **B4** | `04_medidas_efectividad_B4.csv`, `04_MoE_y_criterios_operacionales.md` | 7 medidas/criterios (`MOE-01`–`MOE-07`) |
| **Trazabilidad y soporte** | `05_trazabilidad_B1_B4.csv`, `06_relaciones_actor_caso_uso.csv`, `07_asuntos_abiertos_mapeo_labo.csv`, `01_Caso_y_alcance.md`, `03_Relaciones_y_trazabilidad.md`, `05_Asuntos_abiertos_y_riesgos.md`, `06_Consolidacion_y_punto_partida_W1.md` | 14 asuntos generales (`OPEN-01`–`OPEN-14`), mapeo de 8 asuntos de laboratorio (`AP-01`–`AP-08`), 7 decisiones (`DEC-01`–`DEC-07`) |
| **Modelo SysML v2** | `01_caja_negra/model/sysml/EcoTrafico_CajaNegra-v2.sysml` | Paquete `EcoTrafico_CajaNegra`, puertos tipados, flujos `FL-01`–`FL-11`, `NEED-01`–`NEED-11`, `UC-01`–`UC-08`, `MOE-01`–`MOE-07` y vistas |

> **Nota de nomenclatura detectada:** `06_Consolidacion_y_punto_partida_W1.md` menciona `data/07_asuntos_abiertos_mapeo_laboratorio.csv`, mientras que el archivo real entregado es `07_asuntos_abiertos_mapeo_labo.csv`. Prevalece el nombre físico real del repositorio.

---

## 2. Tabla de auditoría de las fuentes B1–B4

### 2.1. B1 – Necesidades de interesados (`NEED-01` a `NEED-11`)

| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha o pregunta |
|---|---|---|---|
| B1 | `NEED-01` (`STK-01`, `STK-02`; Alta; Primera fase) | Integrar información ambiental (temperatura, humedad, calidad del aire/partículas, CO₂) y flujo vehicular contextualizada por zona/intersección y periodo. | ¿Cuántas y cuáles intersecciones componen el piloto (`AP-03`/`OPEN-01`)? ¿Qué granularidad espacial y temporal se aprueba? ¿La necesidad de actualización cada 5 s tiene tolerancia definida? |
| B1 | `NEED-02` (`STK-02`; Alta; Primera fase) | Emitir avisos oportunos y contextualizados ante condiciones sobre umbral, manteniendo la activación local en `< 500 ms`. | `< 500 ms` solo aplica a alerta local; ¿cuál es el inicio/fin exacto de esa medición (`AP-05`)? ¿Cuál es el canal y plazo máximo de notificación remota (`AP-05`/`OPEN-05`)? ¿Están validados los criterios de histéresis o escalamiento? |
| B1 | `NEED-03` (`STK-03`; Alta; Primera fase) | Conservar y permitir consultar registros históricos consistentes y trazables para comparar zonas y periodos. | ¿Cuál es el horizonte de retención histórica y calendario de conservación (`OPEN-14`)? ¿Qué reglas de calidad histórica y formatos de consulta/exportación se exigen (`OPEN-12`)? |
| B1 | `NEED-04` (`STK-04`; Media; Primera fase condicionada) | Exponer información pública comprensible, pertinente y con referencia de antigüedad para ciudadanos/conductores. | Condicionada: faltan política de publicación, nivel de agregación, canal de consulta y accesibilidad (`AP-08`/`OPEN-08`). No comprometer publicación irrestricta hasta su aprobación. |
| B1 | `NEED-05` (`STK-05`; Alta; Primera fase) | Informar el estado de continuidad de los datos e incidencias que requieren intervención técnica autorizada. | ¿Qué alcance exacto tendrá el estado técnico visible y qué acciones de mantenimiento remoto (si existen) están autorizadas? Falta precisar si `STK-05` recibe avisos proactivos o solo consulta bajo demanda. |
| B1 | `NEED-06` (`STK-06`; Media; Primera fase) | Distinguir explícitamente información válida, inválida, incompleta, atrasada, ausente o no evaluada sin alterar el registro original. | ¿Cuáles son las reglas operacionales de validez, duplicidad, retraso y corrección por cada variable (`OPEN-12`)? ¿Quién aprueba dichas reglas? |
| B1 | `NEED-07` (`STK-01`, `STK-07`; Media; Primera fase – Restricción) | Respetar la restricción de operación autónoma con alimentación solar/baterías y consumo máximo de `1.5 W`. | Es una **restricción de diseño**, no una función ni una MoE. ¿A qué perfil aplica `1.5 W` (pico, promedio o presupuesto continuo), bajo qué estados de operación y en qué punto de medición (`AP-07`/`OPEN-07`)? ¿Cuál es la autonomía mínima exigida sin insolación? |
| B1 | `NEED-08` (`STK-05`, `STK-08`; Alta; Primera fase) | Conservar temporalmente al menos `50 lecturas` durante pérdida de conectividad y sincronizarlas automáticamente al restablecerse el enlace. | ¿Qué unidad exacta representa una "lectura" (por variable individual, registro multivariable o paquete)? ¿Cuál es la política de desbordamiento (`AP-02`/`OPEN-06`) y el manejo de orden/duplicados (`OPEN-12`)? |
| B1 | `NEED-09` (`STK-09`; Media; **Futura**) | Preparar datos históricos estructurados, consistentes y sincronizados para una futura analítica predictiva con horizonte objetivo de 30 min. | **Fase futura:** no derivar requisitos funcionales de IA comprometidos en primera fase. Queda abierta la definición de variable objetivo, métricas y criterios de validación de predicción (`OPEN-10`). |
| B1 | `NEED-10` (`STK-01`, `STK-10`; Alta; Primera fase) | Distinguir congestión alta (`> 25 veh/min`) de condición crítica compuesta (congestión alta + mala calidad del aire) para apoyar la evaluación humana. | Falta la definición operacional de "mala calidad del aire" (`AP-01`/`OPEN-04`), la ventana de coincidencia temporal (`AP-06`/`OPEN-13`), la ubicación del conteo vehicular (`AP-06`) y la autoridad competente para ejecutar medidas (`OPEN-11`). |
| B1 | `NEED-11` (`STK-06`, `STK-11`; Media; Primera fase) | Asegurar que cada perfil acceda únicamente a información autorizada y que los datos restringidos permanezcan protegidos. | Faltan la política institucional de acceso/publicación, la matriz de roles/permisos, la clasificación público/privado y los criterios de auditoría (`AP-08`/`OPEN-08`). |

### 2.2. B2 – Casos de uso y escenarios (`UC-01` a `UC-08`)

| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha o pregunta |
|---|---|---|---|
| B2 | `UC-01` (`ACT-02`, `ACT-03`; Primera fase) | Responder consultas integradas de las cinco variables con valor, unidad, marca temporal, ubicación y estado de disponibilidad/calidad; diferenciar datos parciales o ausentes de normalidad; rechazar parámetros fuera de alcance. | Faltan polígonos/puntos del piloto (`AP-03`/`OPEN-01`), granularidad espacial/temporal, política de acceso (`AP-08`) y criterios de tiempo de respuesta para consultas. |
| B2 | `UC-02` (`ACT-02`; Primera fase) | Evaluar mediciones válidas contra umbrales (`CO₂ > 1000 ppm`, `T > 38 °C`, `ICA > 150`); activar alerta local en `< 500 ms` con contexto (variable, valor, unidad, umbral, tiempo, ubicación); no disparar por dato inválido/ausente; mantener alerta local y retención si cae la conectividad. | Falta validar justificación de `CO₂ > 1000 ppm` (`OPEN-03`), escala/fuente de ICA y partículas (`AP-04`/`OPEN-02`), inicio/fin y perfil de carga de `< 500 ms`, canal/plazo de notificación remota (`AP-05`/`OPEN-05`) y reglas de escalamiento/validez (`OPEN-12`). |
| B2 | `UC-03` (`ACT-03`; Primera fase) | Recuperar y presentar series/comparaciones históricas por zona, variable y periodo declarando vacíos y diferencias de cobertura, preservando trazabilidad espacio-temporal. | Faltan horizonte de retención (`OPEN-14`), formatos de exportación, límites máximos de volumen/periodo consultable y reglas de calidad histórica (`OPEN-12`). |
| B2 | `UC-04` (`ACT-04`; gob. `ACT-11`; Primera fase condicionada) | Publicar solo información autorizada por zona/corredor indicando marca temporal y antigüedad; no exponer datos restringidos ni presentar ausencia como condición segura. | Bloqueado para cierre hasta aprobar política de publicación, nivel de agregación, canal, accesibilidad y responsable de actualización (`AP-08`/`OPEN-08`). |
| B2 | `UC-05` (`ACT-05`; apoyo `STK-08`, `ACT-08`; Primera fase) | Detectar pérdida de conectividad, mantener operación local reteniendo lecturas con marcas temporales/origen, informar cantidad pendiente y sincronizar automáticamente al recuperar enlace sin declarar recuperación completa antes de confirmación. | Faltan significado de las `50 lecturas`, política de desbordamiento (`AP-02`/`OPEN-06`), criterios de orden/duplicidad y definición de confirmación de sincronización (`OPEN-12`). Falta precisar cómo se refleja `NEED-07` (`1.5 W`) en el escenario. |
| B2 | `UC-06` (`ACT-06`; gob. `ACT-11`; Primera fase) | Exponer indicadores de disponibilidad, completitud, oportunidad y validez; clasificar registros como válido, inválido, incompleto, atrasado, ausente o "no evaluado"; conservar el dato original sin sobrescritura silenciosa; permitir registro/derivación de incidencias. | Faltan reglas de calidad por variable, tolerancias temporales (p. ej., qué es "atrasado"), procedimiento de corrección y trazabilidad de auditoría (`OPEN-12`), además de matriz de permisos (`AP-08`). |
| B2 | `UC-07` (`ACT-10`; **Futura**) | Intercambiar conjuntos históricos preparados de forma desacoplada con un servicio externo futuro, verificando autorización y contrato sin afectar los servicios de primera fase ante indisponibilidad externa. | **Fase futura:** faltan variable objetivo, fuentes adicionales, contrato de interfaz, latencia, métricas predictivas y gobernanza del modelo (`OPEN-10`). No comprometer en W1 primera fase. |
| B2 | `UC-08` (`ACT-02`, `ACT-07`; Primera fase) | Clasificar congestión alta (`> 25 veh/min`), evaluar condición ambiental aprobada y declarar condición crítica solo ante coincidencia temporal de ambas con datos válidos; no inventar umbral ni ejecutar desvíos automáticamente. | Faltan umbral de mala calidad del aire (`AP-01`/`OPEN-04`), ventana de coincidencia temporal (`AP-06`/`OPEN-13`), punto y ventana del conteo vehicular (`AP-06`), escala ICA/partículas (`AP-04`/`OPEN-02`) y autoridad/protocolo de respuesta (`OPEN-11`). |

### 2.3. B3 – Flujos de contexto y frontera (`FL-01` a `FL-11`)

| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha o pregunta |
|---|---|---|---|
| B3 | `FL-01` (`Entorno → SoI`; Primera fase) | Recibir observaciones externas de temperatura (°C), humedad relativa (%), ICA/material particulado, CO₂ (ppm) y flujo vehicular (veh/min) con referencia temporal y espacial. | No define escala/fuente de ICA ni tipo/unidad de material particulado (`AP-04`/`OPEN-02`); falta definir formato/zona horaria de marca temporal, sistema de referencia espacial y qué condiciones validan la entrada (`OPEN-12`). No existe umbral de alerta para humedad ni para partículas. |
| B3 | `FL-02` (`SoI → Operador`; Primera fase) | Entregar alertas contextualizadas con evento, variable, valor, unidad, umbral, tiempo y ubicación. | Estado *parcialmente definido*: `< 500 ms` cubre solo la activación local; faltan canal, formato, confirmación de recepción y plazo máximo de entrega remota (`AP-05`/`OPEN-05`). No incluye explícitamente referencia a `estadoCalidad` aunque el tipo `AlertaContextualizada` en `.sysml` sí lo declara. |
| B3 | `FL-03` (`SoI → Analista`; Primera fase) | Entregar información integrada e histórica en series con metadatos de tiempo, ubicación y estado de calidad. | Formatos y granularidad por acordar. **Brecha de modelado:** `FL-03` figura con destino exclusivo `Analista` en CSV/SysML, pero también da soporte a `UC-01` (Operador), `UC-06` (Administrador) y `UC-08` (Operador/Autoridad). |
| B3 | `FL-04` (`Operador/Analista → SoI`; Primera fase) | Recibir solicitudes de consulta filtradas por zona, periodo y variables según permisos autorizados. | Parámetros válidos, límites de rango temporal y permisos por rol sin definir (`AP-08`/`OPEN-08`, `OPEN-14`). |
| B3 | `FL-05` (`Ciudadano → SoI`; Primera fase condicionada) | Recibir solicitudes públicas de consulta sobre una zona o corredor. | Pendiente de política de publicación, canal externo y mecanismos de protección ante abuso o acceso indebido (`AP-08`/`OPEN-08`). |
| B3 | `FL-06` (`SoI → Ciudadano`; Primera fase condicionada) | Entregar información pública agregada y autorizada, incluyendo antigüedad y estado de publicación, sin exponer datos restringidos. | Pendiente de política de publicación, nivel de agregación y canal (`AP-08`/`OPEN-08`). |
| B3 | `FL-07` (`Personal técnico → SoI`; Primera fase) | Recibir consultas de estado, incidencias, diagnóstico y acciones autorizadas de mantenimiento. | Alcance de control remoto no definido. **Brecha direccional:** no hay flujo explícito de retorno (`SoI → Personal técnico`) para el informe de estado y cantidad de lecturas pendientes descrito en `UC-05` paso 4. |
| B3 | `FL-08` (`Conectividad → SoI`; Primera fase) | Recibir disponibilidad del enlace y confirmaciones de entrega/sincronización desde infraestructura externa. | Proveedor/servicio externo no seleccionado (`OPEN-09`). **Brecha direccional:** no se modeló un flujo explícito de salida (`SoI → Conectividad`) para los datos/alertas en tránsito durante envío remoto y sincronización. |
| B3 | `FL-09` (`SoI → Administrador`; Primera fase) | Entregar estado de calidad, disponibilidad, completitud, oportunidad, validez e integridad (registros incompletos/atrasados). | Política de calidad, umbrales de oportunidad y permisos pendientes (`OPEN-12`, `AP-08`/`OPEN-08`). |
| B3 | `FL-10` (`SoI → Futuro servicio IA`; **Futura**) | Entregar datos históricos estructurados, limpios, sincronizados y documentados mediante interfaz desacoplada. | **Fase futura:** contrato de interfaz y criterios de preparación/procedencia por definir (`OPEN-10`, `OPEN-12`). |
| B3 | `FL-11` (`Futuro servicio IA → Operador/Analista/Autoridad`; **Futura**) | Recibir predicciones de picos (horizonte objetivo 30 min) y recomendaciones preventivas desde el servicio externo. | **Fase futura** y **externa al SoI**: no origina requisitos funcionales del SoI en primera fase; responsables de decisión y métricas de IA pendientes (`OPEN-10`, `OPEN-11`). |

### 2.4. B4 – Medidas de efectividad, desempeño, umbrales y restricciones (`MOE-01` a `MOE-07`)

| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha o pregunta |
|---|---|---|---|
| B4 | `MOE-01` – Oportunidad de alerta local (`ms`; `< 500 ms`; Primera fase) | Condición de rendimiento/oportunidad para activación local de alerta desde el reconocimiento de una medición válida sobre umbral. | Faltan evento exacto de inicio/fin de medición, perfil de carga y criterios de prueba (`AP-05`). No cubre entrega remota (`OPEN-05`). |
| B4 | `MOE-02` – Actualización oportuna de variables (`s`; `Cada 5 s`; Primera fase) | Es una **medida de desempeño (MoP)**, no una MoE de impacto final; deriva en condición temporal de actualización por variable. | Faltan tolerancia permitida (jitter/retraso), punto de medición y comportamiento ante pérdida o lectura inválida (`OPEN-12`). |
| B4 | `MOE-03` – Continuidad de datos (`lecturas; %`; `≥ 50`; Primera fase) | Deriva en condiciones de conservación temporal durante desconexión y de sincronización posterior. | **Parcialmente definida:** unidad exacta de `50 lecturas` pendiente (`AP-02`/`OPEN-06`), falta porcentaje objetivo de sincronización y política de desbordamiento/duplicidad (`OPEN-12`). |
| B4 | `MOE-04` – Cobertura de información válida (`%`; Primera fase) | Permite evaluar disponibilidad de registros válidos frente al total esperado por zona y periodo. | **Inferida:** no tiene línea base ni meta numérica aprobada; depende del alcance piloto (`AP-03`/`OPEN-01`) y reglas de validez (`OPEN-12`). |
| B4 | `MOE-05` – Utilidad para la gestión (`%; escala`; Primera fase) | Orienta requisitos de usabilidad y contextualización de la información presentada a los distintos perfiles. | **Inferida:** método de evaluación, muestra, tareas y meta por validar con interesados. |
| B4 | `MOE-06` – Preparación de datos para analítica futura (`%`; **Futura**) | Orienta *data readiness* (completitud, consistencia temporal, validez, trazabilidad) para la fase futura; no evalúa precisión de IA. | **Fase futura:** reglas y umbrales por definir; no debe exigirse como criterio comprometido de primera fase ni atribuirse a `UC-03` o `UC-06`. |
| B4 | `MOE-07` – Reconocimiento de criticidad combinada (`%`; `> 25 veh/min`; Primera fase) | Deriva en regla de clasificación combinada (congestión alta + mala calidad del aire) en `UC-08`. | **Parcialmente definida:** falta umbral operacional de mala calidad del aire (`AP-01`/`OPEN-04`), ventana temporal de coincidencia (`AP-06`/`OPEN-13`), punto de conteo (`AP-06`) y meta porcentual de clasificación correcta. |

---

## 3. Hallazgos de consistencia cruzada (sin modificar `01_caja_negra/`)

Durante el contraste entre CSV, Markdown y `01_caja_negra/model/sysml/EcoTrafico_CajaNegra-v2.sysml` se detectaron discrepancias menores de trazabilidad que **no deben corregirse en `01_caja_negra/` sin acuerdo formal**, pero sí deben tenerse presentes en W1 (Issues #2, #3, #6, #7 y #8):

| ID hallazgo | Artefactos en contraste | Discrepancia detectada | Impacto en W1 / acción recomendada |
|---|---|---|---|
| `AUD-01` | `EcoTrafico_CajaNegra-v2.sysml` (`FL-03`) vs. `06_Consolidacion_y_punto_partida_W1.md` y `05_trazabilidad_B1_B4.csv` | En el `.sysml`, la metadata `@Traza` de `FL-03` todavía incluye `NEED-09` (`needs = "NEED-01; NEED-03; NEED-06; NEED-09; NEED-10"`), pese a que la consolidación 1.0 define que `NEED-09` es fase futura vinculada solo a `UC-07`/`FL-10`/`FL-11`. | En W1, **no** trazar requisitos de primera fase desde `FL-03` hacia `NEED-09`. Dejar constancia para eventual fe de erratas aprobada en equipo. |
| `AUD-02` | `05_trazabilidad_B1_B4.csv` (`NEED-03`, `NEED-06`) vs. `06_Consolidacion_y_punto_partida_W1.md` y `.sysml` | La matriz `05_trazabilidad_B1_B4.csv` todavía lista `MOE-06` en las filas de `NEED-03` y `NEED-06`, aunque la consolidación 1.0 retiró `MOE-06` de `UC-03` y `UC-06` y dejó `MOE-06` exclusivamente vinculado a `NEED-09` y `UC-07` (fase futura). | En la matriz W1 (Issue #6), mantener `MOE-06` únicamente asociado a evolución futura (`NEED-09`/`UC-07`) y no como criterio comprometido de primera fase. |
| `AUD-03` | `EcoTrafico_CajaNegra-v2.sysml` (`MOE01`) vs. `02_casos_uso_B2.csv` y `02_Escenarios_B2.md` (`UC-08`) | `MOE01` en `.sysml` declara `useCases = "UC-02; UC-08"`, pero ni `02_casos_uso_B2.csv` ni `02_Escenarios_B2.md` vinculan `MOE-01` (`< 500 ms`) a `UC-08`. | Confirmar con el equipo si el límite `< 500 ms` aplica solo a alerta ambiental local (`UC-02`) o también a clasificación crítica combinada (`UC-08`); no asumirlo automáticamente. |
| `AUD-04` | `EcoTrafico_CajaNegra-v2.sysml` (`MOE05`) y `05_trazabilidad_B1_B4.csv` vs. `02_casos_uso_B2.csv` (`UC-06`) | `MOE-05` aparece vinculado a `NEED-11` en `.sysml` y CSV de trazabilidad, pero `UC-06` solo tiene `MOE-04` (no `MOE-05`), y no existe ninguna MoE específica de protección/privacidad frente a divulgación indebida. | Registrar esta brecha al derivar requisitos de acceso/privacidad (`NEED-11`) y al planificar su verificación (Issue #5). |
| `AUD-05` | `03_flujos_contexto_B3.csv` y `.sysml` (`FL-03`, `FL-07`, `FL-08`) vs. escenarios `UC-01`, `UC-05`, `UC-06`, `UC-08` | En `.sysml`, `OperadorCentroControl` declara `port informacionIntegrada`, pero `FL-03` solo conecta `soi` con `analista`. Además, `FL-07` es solo de entrada (`tecnico → soi`, sin flujo explícito de respuesta de estado/pendientes) y `FL-08` es solo de entrada (`conectividad → soi`, sin flujo explícito de envío/sincronización hacia la red externa). | Al derivar requisitos de interfaz y contexto (Issue #3), explicitar si esos intercambios de retorno son flujos bidireccionales implícitos o si requieren aclaración en el modelo W1 sin alterar `01_caja_negra/`. |
| `AUD-06` | `01_interesados_necesidades_B1.csv` (`STK-07`, `STK-08`) vs. `02b_actores_B2.csv` | `STK-07` (energía) y `STK-08` (comunicaciones) no tienen un ID `ACT-xx` propio en `02b_actores_B2.csv` (aparecen atendidos vía `ACT-05`/`ACT-08` o texto en `UC-05`). | Consistente si no interactúan directamente en primera fase, pero conviene aclararlo al validar responsabilidades en `AP-07` y `AP-02`. |
| `AUD-07` | `07_asuntos_abiertos_mapeo_labo.csv` vs. guía Lab 04 (Actividad 7) | En `AP-05`, el CSV mapea únicamente `OPEN-05` (plazo remoto), mientras la guía añade precisión de **inicio/fin de la medición de `500 ms`**. En `AP-06`, el CSV mapea solo `OPEN-13` (ventana de coincidencia), mientras la guía añade **ubicación del conteo vehicular**. | En el Issue #7 se deben cubrir **ambos** alcances dentro de `AP-05` y `AP-06` y mantener visibles los `OPEN` sin código `AP`. |
| `AUD-08` | `EcoTrafico_CajaNegra-v2.sysml` (`ObservacionAmbientalVial`, `AlertaContextualizada`) | `ica` y `materialParticulado` no declaran unidad/escala en el modelo (`AP-04`/`OPEN-02`); `marcaTemporal` y `referenciaEspacial` están tipados como `String` sin formato/zona horaria definida. `AlertaContextualizada` sí incluye `estadoCalidad`, aunque `FL-02` en CSV no lo enumera explícitamente. | Precisar qué metadatos mínimos debe exigir el requisito de observación/alerta dejando escala y formato como pendientes donde corresponda. |
| `AUD-09` | `06_Consolidacion_y_punto_partida_W1.md` vs. nombre físico del CSV | Referencia a `07_asuntos_abiertos_mapeo_laboratorio.csv` en lugar de `07_asuntos_abiertos_mapeo_labo.csv`. | Documentar el nombre físico real del repositorio; no renombrar archivos en `01_caja_negra/`. |

---

## 4. Análisis de celdas vacías y ausencias en matrices (sin rellenarlas)

| Matriz / Vista | Celda vacía o ausencia observada | Clasificación | Explicación |
|---|---|---|---|
| `05_trazabilidad_B1_B4.csv` | `NEED-07` sin MoE (`Restricción; sin MoE`) | **Legítima** | El límite de `1.5 W` es una restricción de diseño y eficiencia energética, no una medida de efectividad operacional. No debe inventarse una MoE solo para llenar la celda. |
| `06_relaciones_actor_caso_uso.csv` | `ACT-01` (`Gerencia de Movilidad y Gestión Ambiental`) sin filas | **Legítima** | `ACT-01` es un interesado institucional sin caso de uso directo confirmado en primera fase; la interacción agregada queda como opcional/futura. |
| `06_relaciones_actor_caso_uso.csv` | `ACT-07` (`Autoridad de tránsito`) sin flujo propio en B3 de primera fase | **Observación / brecha parcial** | En `UC-08` paso 6 el operador comparte evidencia con la autoridad (fuera del SoI). Solo aparece puerto `predicciones` (`FL-11`) para fase futura. Confirmar si requiere interfaz directa con el SoI. |
| `EcoTrafico_CajaNegra-v2.sysml` (`matrizCasosUsoNecesidades`) | `NEED-09` sin conexión con `UC-01`..`UC-06`, `UC-08` | **Legítima** | `NEED-09` pertenece exclusivamente a la fase futura (`UC-07`). |
| `EcoTrafico_CajaNegra-v2.sysml` (`matrizCasosUsoNecesidades`) | `NEED-04` solo en `UC-04`; `NEED-07` solo en `UC-05`; `NEED-10` solo en `UC-08` | **Legítima** | Cada necesidad tiene un alcance acotado y trazable; no se deben forzar relaciones artificiales hacia otros casos de uso. |
| `EcoTrafico_CajaNegra-v2.sysml` (`ContextoEcoTrafico`) | `gerencia` y `responsableDatos` sin puertos ni flujos | **Legítima** | Son roles institucional/de gobernanza que no ejecutan intercambios técnicos directos en la línea base de primera fase. |
| `EcoTrafico_CajaNegra-v2.sysml` (`ContextoEcoTrafico`) | `operador.informacionIntegrada` sin flujo entrante conectado | **Brecha de modelado (ver `AUD-05`)** | El puerto existe en el tipo `OperadorCentroControl`, pero `FL-03` solo se conecta a `analista`. Tenerlo presente para W1. |
| `03_flujos_contexto_B3.csv` | Ausencia de `include` / `extend` entre `UC-01`–`UC-08` | **Legítima (`DEC-07`)** | Las relaciones documentadas son dependencias operacionales o informativas, no inclusiones/extensiones UML obligatorias. |

---

## 5. Control de asuntos abiertos (`AP-01`–`AP-08` y `OPEN-01`–`OPEN-14`)

### 5.1. Asuntos mapeados al laboratorio (`07_asuntos_abiertos_mapeo_labo.csv`)

| AP | OPEN | Asunto | Impacto directo en la derivación W1 |
|---|---|---|---|
| `AP-01` | `OPEN-04` | Umbral de mala calidad del aire para condición crítica | Bloquea cerrar la regla compuesta de `NEED-10`/`UC-08`/`MOE-07`. |
| `AP-02` | `OPEN-06` | Significado exacto de `50 lecturas` (y política de desbordamiento) | Impide dimensionar y verificar `NEED-08`/`UC-05`/`MOE-03`. |
| `AP-03` | `OPEN-01` | Número y ubicación de intersecciones piloto | Afecta cobertura espacial, alcance y línea base de `MOE-04`. |
| `AP-04` | `OPEN-02` | Escala ICA, fuente y método de material particulado | Afecta validez y comparabilidad de `FL-01`, `UC-02` y `UC-08`. |
| `AP-05` | `OPEN-05` | Tiempo máximo de notificación remota *(+ inicio/fin de `< 500 ms` según Lab 04)* | Afecta reproducibilidad de `MOE-01` y deja pendiente el plazo de `FL-02` hacia el centro de control. |
| `AP-06` | `OPEN-13` | Ventana de coincidencia temporal para criticidad *(+ punto/ventana de conteo vehicular según Lab 04)* | Evita combinar eventos no simultáneos y precisa clasificación de `> 25 veh/min` en `UC-08`. |
| `AP-07` | `OPEN-07` | Perfil operacional al que aplica `1.5 W` | Afecta interpretación y verificación de la restricción `NEED-07`. |
| `AP-08` | `OPEN-08` | Canal y política de publicación ciudadana (y privacidad) | Condiciona el cierre de `NEED-04`/`NEED-11`, `UC-04`, `FL-05`, `FL-06` y permisos de `UC-06`. |

### 5.2. Asuntos generales `OPEN` sin código `AP` asignado

Deben seguir visibles durante W1 para no perder trazabilidad de riesgos (insumo para Issue #7):

| OPEN | Asunto | Motivo de seguimiento en W1 |
|---|---|---|
| `OPEN-03` | Contexto y justificación de `CO₂ > 1000 ppm` | Validar pertinencia del umbral en ambiente urbano exterior antes de aprobar el requisito de alerta. |
| `OPEN-09` | Proveedores/servicios externos de conectividad y mapas | Condiciona futuras definiciones de interfaz externa en `FL-08` y visualización. |
| `OPEN-10` | Métricas y validación de predicción a 30 min | Pertenece a evolución futura (`NEED-09`/`UC-07`); no bloquea primera fase. |
| `OPEN-11` | Autoridad que aprueba/ejecuta desvíos preventivos | Delimita que el SoI solo informa/clasifica y no automatiza decisiones (`UC-08`). |
| `OPEN-12` | Reglas de validez, duplicidad, retraso y corrección | Esencial para requisitos de calidad (`NEED-06`), históricos (`NEED-03`) y sincronización (`NEED-08`). |
| `OPEN-14` | Retención histórica y calendario de conservación | Necesario para cerrar verificabilidad de `UC-03` (`NEED-03`) y evolución `UC-07` (`NEED-09`). |

---

## 6. Distinción metodológica B4 para no confundir tipos en W1

| Categoría | Elemento en el caso | Regla de derivación hacia W1 |
|---|---|---|
| **MoE** (efecto operacional) | `MOE-01` (oportunidad de alerta local), `MOE-03` (continuidad), `MOE-04` (cobertura válida), `MOE-05` (utilidad), `MOE-07` (reconocimiento de criticidad); `MOE-06` (futura) | No copiar literalmente como requisito funcional; orientan criterios de calidad, rendimiento o verificación. |
| **MoP** (desempeño) | Actualización cada `5 s` (`MOE-02`); latencia local `< 500 ms` (parte operativa de `MOE-01`) | Derivar como requisito de rendimiento/tiempo manteniendo tolerancias o puntos de medición como pendientes. |
| **Umbral operacional** | `CO₂ > 1000 ppm`, `T > 38 °C`, `ICA > 150`, flujo `> 25 veh/min` | Reglas que activan clasificación o alerta; conservar exactas y sujetas a validación (`OPEN-03`, `AP-04`, `AP-06`). |
| **Restricción** | Alimentación solar/baterías y consumo máximo `1.5 W` (`NEED-07`); operación exterior; conservación mínima de `50 lecturas` | Derivar como restricción/condición límite del sistema sin definir arquitectura física ni omitir `AP-07`/`AP-02`. |

---

## 7. Criterio de salida hacia Issues #2 y #3

La auditoría B1–B4 queda completa como línea base de entrada para derivar requisitos candidatos (`ET-REQ-xxx`):

- **Issue #2 (Jackeline – B1/B2):** derivar desde `NEED-01`–`NEED-08`, `NEED-10`, `NEED-11` y `UC-01`–`UC-06`, `UC-08`, respetando las brechas de Sección 2 y manteniendo `NEED-09`/`UC-07` marcados como fase futura.
- **Issue #3 (Alexander – B3/condiciones externas):** derivar desde `FL-01`–`FL-09`, condiciones de frontera, metadatos mínimos y restricciones externas, atendiendo especialmente las brechas direccionales (`AUD-05`) y `AP-01`–`AP-08` sin inventar valores.
- **Issue #7 (Alexander – AP):** consolidar `AP-01`–`AP-08` incorporando los matices de `AUD-07` y dando visibilidad a los seis `OPEN` restantes.

**Checklist de cierre del Issue #1:**
- [x] Se auditaron `NEED-01`–`NEED-11`, `UC-01`–`UC-08`, `FL-01`–`FL-11` y `MOE-01`–`MOE-07`.
- [x] Se documentaron discrepancias entre CSV, Markdown y `EcoTrafico_CajaNegra-v2.sysml` sin alterar `01_caja_negra/`.
- [x] Se analizaron las celdas vacías sin rellenarlas artificialmente.
- [x] No se introdujeron componentes internos, tecnologías ni valores inventados.
- [x] La IA predictiva a 30 min se mantuvo explícitamente como fase futura.
- [ ] Pendiente: revisión cruzada mediante Pull Request desde `feature/lab4-auditoria` por un integrante distinto del autor.