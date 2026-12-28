# Revisión de calidad de requisitos W1

- **Issue:** #4
- **Responsable:** Evelin (`evelin-vasquez-a`)
- **Alcance:** ET-REQ-001 a 030, con las correcciones del PR #13.

**Escala:** ✔ cumple · △ parcial o con pendientes · ✘ no cumple. La factibilidad es preliminar, porque aún no hay diseño.

**Estados:** «Pendiente», «Parcial» y «Diferido» son hallazgos abiertos que quedan registrados para el equipo; no invalidan el catálogo, cuyos requisitos siguen siendo candidatos.

## 1. Matriz de calidad

| ET-REQ | Necesario | Claro | Completo | Atómico | Verificable | Factible | Consistente | Trazable |
|---|---|---|---|---|---|---|---|---|
| 001 | ✔ | ✔ | △ | △ | △ | ✔ | ✔ | ✔ |
| 002 | ✔ | ✔ | △ | ✘ | △ | ✔ | ✔ | ✔ |
| 003 | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | ✔ |
| 004 | ✔ | ✘ | △ | ✔ | ✘ | ✔ | ✔ | ✔ |
| 005 | ✔ | ✔ | △ | ✘ | △ | ✔ | ✔ | ✔ |
| 006 | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ |
| 007 | ✔ | ✔ | △ | ✘ | △ | ✔ | △ | ✔ |
| 008 | ✔ | ✘ | △ | ✘ | ✘ | ✔ | ✔ | ✔ |
| 009 | ✔ | △ | △ | ✘ | △ | ✔ | △ | ✔ |
| 010 | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ |
| 011 | ✔ | ✔ | △ | ✔ | △ | △ | ✔ | ✔ |
| 012 | ✔ | ✔ | △ | ✔ | △ | △ | ✔ | ✔ |
| 013 | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| 014 | ✔ | ✔ | △ | ✔ | ✘ | ✔ | ✔ | ✔ |
| 015 | ✔ | ✔ | △ | ✔ | ✘ | ✔ | ✔ | ✔ |
| 016 | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ |
| 017 | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ |
| 018 | ✔ | ✔ | △ | ✘ | △ | ✔ | ✔ | ✔ |
| 019 | ✔ | ✔ | ✔ | △ | ✔ | ✔ | ✔ | △ |
| 020 | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ |
| 021 | ✔ | ✔ | ✔ | ✔ | ✔ | △ | ✔ | ✔ |
| 022 | ✔ | △ | △ | △ | △ | ✔ | ✔ | ✔ |
| 023 | ✔ | ✔ | △ | ✔ | ✘ | ✔ | ✔ | ✔ |
| 024 | ✔ | △ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| 025 | ✔ | △ | △ | △ | △ | ✔ | ✔ | ✔ |
| 026 | ✔ | ✔ | △ | ✔ | △ | △ | ✔ | ✔ |
| 027 | ✔ | ✔ | △ | △ | △ | △ | ✔ | ✔ |
| 028 | ✔ | ✘ | ✘ | ✔ | ✘ | △ | ✔ | ✔ |
| 029 | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | ✔ |
| 030 | ✔ | △ | △ | ✘ | △ | ✔ | ✔ | ✔ |

## 2. Hallazgos y correcciones propuestas

| ET-REQ | Hallazgo | Corrección propuesta | Estado |
|---|---|---|---|
| 001 | No indica quién consulta; «calidad del aire/material particulado» depende de AP-04; une consultar y diferenciar datos ausentes. | Nombrar al operador y al analista; precisar la variable al cerrar AP-04. | Pendiente |
| 002 | Une evaluar, generar alerta y abstenerse. Lista AP-05/OPEN-05 aunque el tiempo pasó a 012 y 014; su origen sigue identificado (Trazable ✔). | Separar evaluación y generación de alerta; retirar AP-05 y OPEN-05. | Pendiente |
| 003 | «Trazabilidad espacio-temporal» es vago; une consultar y comparar. La retención (OPEN-14) se cubre en 023. | Exigir marca temporal y ubicación en cada registro. | Pendiente |
| 004 | «Comprensible» no es medible; falta que la ausencia de datos no se presente como condición segura (UC-04). | Definir criterio de comprensión y agregar la condición de ausencia de datos. | Pendiente |
| 005 | Une tres informaciones; incluye una nota pendiente en el enunciado; FL-07 no tiene retorno (AUD-05); «autorizado» repite el control de acceso de 009. | Quitar «autorizado», mover la nota a pendientes, evaluar separación y aclarar el flujo de respuesta. | Pendiente |
| 006 | Indicadores trasladados a 022, con FL-09 retirada de sus fuentes. Faltan reglas de clasificación (OPEN-12). | Definir las reglas de clasificación. | Corregido |
| 007 | Une detectar y retener; unidad de «50 lecturas» pendiente (AP-02); tipo «Funcional / Restricción» fuera de la taxonomía. | Separar detección; tipo «Funcional». | Pendiente |
| 008 | Se quitó la comunicación duplicada. Aún une congestión y criticidad; «mala calidad del aire» sin definición (AP-01). | Separar ambas clasificaciones; estado «Pendiente de validación». | Parcial |
| 009 | Une restringir y auditar; «información restringida» sin definir (AP-08); tipo fuera de la taxonomía. | Separar acceso y auditoría; tipo «Calidad». | Pendiente |
| 010 | Escala, unidades y formatos pendientes (AP-04, OPEN-12). | Mantener; completar al cerrar pendientes. | Pendiente |
| 011 | Intervalo sin tolerancia ni punto de medición; riesgo frente al consumo de 026. | Definir tolerancia y punto de medición; analizar factibilidad. | Pendiente |
| 012 | Inicio y fin de los 500 ms sin definir (AP-05). | Definir eventos y perfil de carga. | Pendiente |
| 013 | Única comunicación del evento crítico. | Mantener. | Corregido |
| 014 | Plazo TBD; el enunciado mezcla una aclaración. | Mover «independiente del límite…» a la justificación. | Pendiente |
| 015 | Limitado al formato de entrega; formato TBD. | Aprobar el formato estructurado. | Corregido; formato pendiente |
| 016 | Control de permisos retirado; «alcance» y «rango temporal habilitado» sin definir (AP-03, OPEN-14). | Definir ambos al cerrar los pendientes. | Corregido |
| 017 | Control de acceso retirado; canal y política pendientes (AP-08). | Completar al cerrar AP-08. | Corregido |
| 018 | Control de acceso retirado; aún une consultas y acciones. | Separar consultas y acciones. | Parcial |
| 019 | La cláusula «sin proveedor ni tecnología propietarios» no tiene fuente en B1–B4 y mezcla la recepción con una restricción tecnológica. | Revisarla al definir tecnologías y proveedores en etapas posteriores de MagicGrid. | Diferido; no se solicitó en PR #13 |
| 020 | Confirmación, orden y duplicados sin definir (OPEN-12). | Definir qué es una confirmación válida. | Pendiente |
| 021 | Complementa a 007; factibilidad por confirmar en diseño. | Mantener. | Sin acción |
| 022 | Agrega «inválidos», concentra indicadores y retira el acceso repetido; «integridad» sin definir; une indicadores y detalle. | Definir «integridad». | Parcial |
| 023 | Retención TBD (OPEN-14). | Aprobar calendario de conservación. | Pendiente |
| 024 | «Sobrescritura silenciosa» admite varias lecturas. | Redactar: conservar el registro original sin modificarlo. | Pendiente |
| 025 | Control de acceso retirado; une registrar y derivar; «procedimiento autorizado» sin definir (OPEN-12). | Definir el procedimiento y evaluar separar registro y derivación. | Parcial |
| 026 | Perfil y punto de medición TBD (AP-07). | Definir perfil y analizar factibilidad. | Pendiente |
| 027 | Autonomía sin insolación no definida (AP-07); une fuente de energía e independencia de la red; factibilidad por confirmar. | Definir autonomía mínima. | Pendiente |
| 028 | No hay especificaciones ambientales aprobadas. | Aprobar rangos y exposición de las zonas piloto. | Pendiente |
| 029 | Prohíbe los desvíos automáticos, pero «limitar su operación a informar, clasificar y alertar» puede leerse como exclusión de recibir, conservar y sincronizar. | «…no deberá ejecutar automáticamente desvíos vehiculares ni medidas de control vial». | Mejora sugerida |
| 030 | Une entrega e independencia; omite «documentados» de FL-10. Fase futura. | Separar la independencia y agregar «documentados». | Pendiente |

## 3. Observaciones generales

- Una NEED, UC, FL o MOE puede ser fuente de un requisito. Sin embargo, 001–009, 011, 012, 014, 020, 021, 023–025 y 028–030 anotan dos o más IDs en Fuente_Primaria; la guía pide una primaria y las demás como complementarias.
- Los tipos válidos según la guía son: funcional, rendimiento/tiempo, calidad, interfaz y restricción. Conviene unificar el CSV (007 y 009 usan tipos combinados o distintos).
- TBD significa «por definir». Los requisitos con valores TBD no deben pasar a «Validado» hasta que exista una decisión registrada.