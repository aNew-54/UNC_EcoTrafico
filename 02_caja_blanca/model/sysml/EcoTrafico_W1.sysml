package EcoTrafico_W1 {

    // ============================================================
    // MAGICGRID – SOLUCIÓN / CAJA BLANCA – W1 REQUISITOS DEL SISTEMA
    // Fuentes: 02_caja_blanca/data/08_catalogo_requisitos_W1.csv (ET-REQ-001..030)
    //          02_caja_blanca/data/09_matriz_verificacion_W1.csv
    // Entrada: paquete EcoTrafico_CajaNegra (línea base B1–B4, no se modifica).
    //
    // Regla de W1: el SoI sigue siendo una única unidad. Este modelo no
    // descompone PlataformaEcoTrafico en componentes internos ni anticipa
    // W2/W3. Los requisitos tienen como sujeto el SoI de caja negra.
    //
    // Asuntos abiertos AP-01..AP-08: no se inventan valores. Donde un
    // requisito lo cita en Asuntos_Pendientes, se registra con @Issue
    // usando el asunto de 02_caja_blanca/data/11_registro_AP_W1.csv.
    // ============================================================

    private import EcoTrafico_CajaNegra::*;
    private import ModelingMetadata::*;
    private import RequirementDerivation::*;
    private import ScalarValues::*;
    private import VerificationCases::*;
    private import Views::*;

    // ------------------------------------------------------------
    // Metadatos de W1
    // ------------------------------------------------------------
    metadata def TrazaW1 {
        attribute id : String [0..1];
        attribute tipo : String [0..1];
        attribute prioridad : String [0..1];
        attribute fuentePrimaria : String [0..1];
        attribute fuentesSecundarias : String [0..1];
        attribute fase : String [0..1];
        attribute estado : String [0..1];
        attribute asuntosPendientes : String [0..1];
    }

    metadata def CriterioVerificacion {
        attribute requisito : String [0..1];
        attribute condiciones : String [0..1];
        attribute criterioAceptacion : String [0..1];
        attribute evidenciaPrevista : String [0..1];
        attribute estado : String [0..1];
        attribute asuntosPendientes : String [0..1];
    }

    // ------------------------------------------------------------
    // Asuntos abiertos que condicionan W1 (07_asuntos_abiertos_mapeo_laboratorio.csv)
    // AP-01 / OPEN-04  Umbral de mala calidad del aire para condición crítica
    // AP-02 / OPEN-06  Significado de 50 lecturas
    // AP-03 / OPEN-01  Número y ubicación de intersecciones piloto
    // AP-04 / OPEN-02  Escala ICA, fuente y método de partículas
    // AP-05 / OPEN-05  Tiempo máximo de notificación remota (y inicio/fin de < 500 ms)
    // AP-06 / OPEN-13  Ventana de coincidencia temporal (y punto de conteo vehicular)
    // AP-07 / OPEN-07  Perfil al que aplica 1.5 W
    // AP-08 / OPEN-08  Canal y política de publicación ciudadana
    // ------------------------------------------------------------

    // ------------------------------------------------------------
    // Tipos de requisito de sistema (sujeto: SoI de caja negra).
    // Tipos válidos según la guía: funcional, rendimiento/tiempo,
    // calidad, interfaz y restricción. Los tipos combinados del
    // catálogo (ET-REQ-007, ET-REQ-009) se asignan al primero o a
    // restricción y conservan su texto original en @TrazaW1.
    // ------------------------------------------------------------
    requirement def RequisitoSistemaW1 {
        subject soi : PlataformaEcoTrafico;
        doc /* Requisito de sistema W1 expresado sobre la frontera del SoI. */
    }
    requirement def RequisitoFuncional :> RequisitoSistemaW1 {
        doc /* Función observable desde el exterior del SoI. */
    }
    requirement def RequisitoInterfaz :> RequisitoSistemaW1 {
        doc /* Intercambio en la frontera del SoI (flujos B3). */
    }
    requirement def RequisitoRendimiento :> RequisitoSistemaW1 {
        doc /* Condición de tiempo o desempeño. */
    }
    requirement def RequisitoCalidad :> RequisitoSistemaW1 {
        doc /* Atributo de calidad o continuidad. */
    }
    requirement def RequisitoRestriccion :> RequisitoSistemaW1 {
        doc /* Restricción de diseño u operación. */
    }

    // ------------------------------------------------------------
    // Requisitos del sistema ET-REQ-001..ET-REQ-030
    // ------------------------------------------------------------

    requirement <'ET-REQ-001'> consultaIntegradaVariables : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá permitir consultar de forma integrada por zona o intersección y periodo las mediciones de temperatura (°C), humedad relativa (%), calidad del aire/material particulado, CO₂ (ppm) y flujo vehicular (veh/min), incluyendo valor, unidad, marca temporal, ubicación y estado de disponibilidad o calidad, diferenciando datos parciales o ausentes de condición normal. */
        @TrazaW1 {
            id = "ET-REQ-001";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "NEED-01; UC-01";
            fuentesSecundarias = "FL-01; FL-03; FL-04; MOE-04; MOE-05";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-03; AP-04; OPEN-01; OPEN-02; AP-08; OPEN-08";
        }
        @Rationale {
            text = "Responde a la necesidad de monitoreo ambiental y vehicular contextualizado por zona y periodo, asegurando trazabilidad y evitando confundir ausencia de datos con normalidad. (La frecuencia de actualización de 5 s de MOE-02 se deriva por separado desde ET-REQ-010+).";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
        @Issue {
            text = "AP-08: Canal y política de publicación ciudadana (y privacidad)";
        }
    }

    requirement <'ET-REQ-002'> evaluacionUmbralesAlerta : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá evaluar las mediciones válidas contra los umbrales operacionales establecidos (CO₂ > 1000 ppm, temperatura > 38 °C e ICA > 150) y generar una alerta contextualizada que incluya variable, valor, unidad, umbral, marca temporal, ubicación y estado de calidad, absteniéndose de activar alertas ante datos inválidos o ausentes. */
        @TrazaW1 {
            id = "ET-REQ-002";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "NEED-02; UC-02";
            fuentesSecundarias = "FL-01; FL-02";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-04; AP-05; OPEN-02; OPEN-03; OPEN-05; OPEN-12";
        }
        @Rationale {
            text = "Permite avisos oportunos ante superación de umbrales ambientales con información contextual mínima y sin falsas alertas por datos no válidos. (El criterio de rendimiento local < 500 ms y el comportamiento offline se separan desde ET-REQ-010+).";
        }
        attribute umbralCO2_ppm : Real = 1000.0;
        attribute umbralTemperatura_C : Real = 38.0;
        attribute umbralICA : Real = 150.0;
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
        @Issue {
            text = "AP-05: Tiempo máximo de notificación remota";
        }
    }

    requirement <'ET-REQ-003'> consultaHistorica : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá permitir consultar y comparar series históricas de las variables monitoreadas entre distintas zonas y periodos, preservando la trazabilidad espacio-temporal y declarando explícitamente vacíos o diferencias de cobertura. */
        @TrazaW1 {
            id = "ET-REQ-003";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "NEED-03; UC-03";
            fuentesSecundarias = "FL-03; FL-04; MOE-04; MOE-05";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-03; OPEN-01; OPEN-12; OPEN-14";
        }
        @Rationale {
            text = "Habilita el análisis histórico y comparativo entre zonas y periodos sin ocultar faltantes de información. (La política de conservación y retención histórica OPEN-14 se deriva por separado desde ET-REQ-010+).";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
    }

    requirement <'ET-REQ-004'> publicacionCiudadana : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá publicar información ciudadana comprensible, agregada y autorizada por zona o corredor, indicando marca temporal y antigüedad respecto al momento de consulta. */
        @TrazaW1 {
            id = "ET-REQ-004";
            tipo = "Funcional";
            prioridad = "Media";
            fuentePrimaria = "NEED-04; UC-04";
            fuentesSecundarias = "NEED-11; FL-05; FL-06; MOE-05";
            fase = "Primera fase condicionada";
            estado = "Candidato";
            asuntosPendientes = "AP-08; OPEN-08";
        }
        @Rationale {
            text = "Atiende la transparencia hacia ciudadanos y conductores bajo los lineamientos de la política de publicación institucional. (La restricción de no divulgar datos restringidos se cubre en ET-REQ-009).";
        }
        @Issue {
            text = "AP-08: Canal y política de publicación ciudadana (y privacidad)";
        }
    }

    requirement <'ET-REQ-005'> reporteEstadoTecnico : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá informar al personal técnico autorizado el estado de continuidad de los datos, la cantidad de lecturas pendientes de sincronización y las incidencias técnicas que requieran intervención (catálogo exacto de incidencias y estados visibles pendiente de validación). */
        @TrazaW1 {
            id = "ET-REQ-005";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "NEED-05; UC-05";
            fuentesSecundarias = "FL-07";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-02; OPEN-06";
        }
        @Rationale {
            text = "Facilita el diagnóstico y mantenimiento oportuno ante interrupciones de operación o conectividad. Nota AUD-05: FL-07 en Caja Negra es solo de entrada (Técnico -> SoI); no existe flujo de salida explícito en B3 para el reporte.";
        }
        @Issue {
            text = "AP-02: Significado exacto de «50 lecturas» y política de desbordamiento";
        }
    }

    requirement <'ET-REQ-006'> clasificacionEstadosCalidad : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá clasificar cada registro como válido, inválido, incompleto, atrasado, ausente o no evaluado. */
        @TrazaW1 {
            id = "ET-REQ-006";
            tipo = "Funcional";
            prioridad = "Media";
            fuentePrimaria = "NEED-06; UC-06";
            fuentesSecundarias = "FL-03; MOE-04";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-04; AP-08; OPEN-02; OPEN-08; OPEN-12";
        }
        @Rationale {
            text = "Garantiza la confiabilidad e integridad de la información utilizada en monitoreo, alertas y análisis histórico. (La exposición de indicadores de calidad se cubre en ET-REQ-022; la inmutabilidad del registro original y el registro de incidencias se derivan por separado desde ET-REQ-010+).";
        }
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
        @Issue {
            text = "AP-08: Canal y política de publicación ciudadana (y privacidad)";
        }
    }

    requirement <'ET-REQ-007'> retencionLocalTemporal : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá detectar la pérdida de conectividad y retener localmente al menos 50 lecturas con sus marcas temporales y origen durante la interrupción del enlace. */
        @TrazaW1 {
            id = "ET-REQ-007";
            tipo = "Funcional / Restricción";
            prioridad = "Alta";
            fuentePrimaria = "NEED-08; UC-05";
            fuentesSecundarias = "FL-08; MOE-03";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-02; OPEN-06; OPEN-09; OPEN-12";
        }
        @Rationale {
            text = "Asegura la continuidad operativa y minimiza la pérdida de información durante fallos de enlace externo. (La sincronización automática y confirmación de recuperación se separan desde ET-REQ-010+; Nota AUD-05: FL-08 es solo de entrada en B3).";
        }
        attribute lecturasRetenidas : Integer;
        require constraint {
            lecturasRetenidas >= 50
        }
        @Issue {
            text = "AP-02: Significado exacto de «50 lecturas» y política de desbordamiento";
        }
    }

    requirement <'ET-REQ-008'> clasificacionCongestionCritica : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá clasificar la congestión vehicular alta (> 25 veh/min) y declarar una condición crítica compuesta únicamente cuando coincidan temporalmente congestión alta y mala calidad del aire con datos válidos. */
        @TrazaW1 {
            id = "ET-REQ-008";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "NEED-10; UC-08";
            fuentesSecundarias = "NEED-02; FL-01; FL-03; MOE-05; MOE-07";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-01; AP-03; AP-04; AP-06; OPEN-01; OPEN-02; OPEN-04; OPEN-11; OPEN-12; OPEN-13";
        }
        @Rationale {
            text = "Apoya la evaluación humana diferenciando la congestión simple de eventos críticos combinados con riesgo ambiental. (La comunicación del evento crítico al operador se cubre en ET-REQ-013; la restricción de no ejecutar desvíos automáticos OPEN-11 se separa desde ET-REQ-010+; no se fuerza < 500 ms por AUD-03).";
        }
        attribute umbralCongestion_veh_min : Real = 25.0;
        @Issue {
            text = "AP-01: Umbral de mala calidad del aire para condición crítica";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
        @Issue {
            text = "AP-06: Ventana de coincidencia temporal para criticidad";
        }
    }

    requirement <'ET-REQ-009'> controlAccesoPerfil : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá restringir el acceso a las consultas y operaciones de acuerdo con el perfil autorizado de cada usuario, registrando la trazabilidad de auditoría sobre los accesos a información restringida. */
        @TrazaW1 {
            id = "ET-REQ-009";
            tipo = "Seguridad / Restricción";
            prioridad = "Media";
            fuentePrimaria = "NEED-11; UC-06";
            fuentesSecundarias = "UC-04; FL-04; FL-05; FL-06; FL-07; FL-09";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-08; OPEN-08";
        }
        @Rationale {
            text = "Asegura la confidencialidad e integridad de la información institucional y ciudadana mediante control de permisos y auditoría. Nota AUD-04: no existe MoE específica de privacidad en Caja Negra.";
        }
        @Issue {
            text = "AP-08: Canal y política de publicación ciudadana (y privacidad)";
        }
    }

    requirement <'ET-REQ-010'> recepcionObservaciones : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá recibir desde el entorno atmosférico y vial las observaciones de temperatura ambiente (°C), humedad relativa (%), calidad del aire (ICA y/o material particulado), concentración de CO₂ (ppm) y flujo vehicular (veh/min), asociando a cada observación su unidad, marca temporal y referencia espacial de la zona o intersección monitoreada. */
        @TrazaW1 {
            id = "ET-REQ-010";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-01";
            fuentesSecundarias = "NEED-01; NEED-02; NEED-10; UC-01; UC-02; UC-08; CTX-02; CTX-03";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-03; AP-04; AP-06; OPEN-01; OPEN-02; OPEN-12";
        }
        @Rationale {
            text = "Formaliza la entrada de frontera de las cinco variables observadas del caso y sus metadatos espacio-temporales mínimos sin definir arquitectura ni tecnología interna. Nota AUD-08: escala/unidad de ICA y material particulado y formato temporal/espacial siguen pendientes.";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
        @Issue {
            text = "AP-06: Ventana de coincidencia temporal para criticidad";
        }
    }

    requirement <'ET-REQ-011'> frecuenciaActualizacion : RequisitoRendimiento {
        doc /* La Plataforma EcoTráfico-IoT deberá actualizar las mediciones válidas de cada variable observada con un intervalo de 5 segundos entre marcas temporales consecutivas, bajo el perfil operacional acordado (tolerancia y punto de medición pendientes de validación). */
        @TrazaW1 {
            id = "ET-REQ-011";
            tipo = "Rendimiento/Tiempo";
            prioridad = "Alta";
            fuentePrimaria = "MOE-02; FL-01";
            fuentesSecundarias = "NEED-01; UC-01; CTX-02; CTX-03";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-03; OPEN-01; OPEN-12";
        }
        @Rationale {
            text = "Separa como requisito temporal independiente (MoP) la condición explícita de actualización cada 5 s derivada de ET-REQ-001, sin confundirla con una MoE de impacto final ni inventar tolerancias.";
        }
        attribute intervalo_s : Real = 5.0;
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
    }

    requirement <'ET-REQ-012'> oportunidadAlertaLocal : RequisitoRendimiento {
        doc /* La Plataforma EcoTráfico-IoT deberá activar la alerta local por superación de umbral ambiental válido en un tiempo menor a 500 ms desde el reconocimiento de la condición, bajo el perfil de carga y los límites de medición aprobados. */
        @TrazaW1 {
            id = "ET-REQ-012";
            tipo = "Rendimiento/Tiempo";
            prioridad = "Alta";
            fuentePrimaria = "MOE-01; FL-02";
            fuentesSecundarias = "NEED-02; UC-02";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-05; OPEN-05; OPEN-12";
        }
        @Rationale {
            text = "Separa el requisito de rendimiento local (< 500 ms) de la evaluación funcional de ET-REQ-002. No aplica a la notificación remota (OPEN-05) ni se fuerza sobre UC-08 hasta aclarar AUD-03; el inicio y fin exacto de medición y el perfil de carga siguen pendientes (AP-05).";
        }
        attribute tiempoAlertaLocal_ms : Real;
        require constraint {
            tiempoAlertaLocal_ms < 500.0
        }
        @Issue {
            text = "AP-05: Tiempo máximo de notificación remota";
        }
    }

    requirement <'ET-REQ-013'> entregaRemotaAlerta : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá entregar al operador del centro de control, mediante el canal remoto habilitado, toda alerta válida por superación de umbral ambiental o condición crítica, incluyendo evento, variable, valor, unidad, umbral, marca temporal, ubicación y estado de calidad. */
        @TrazaW1 {
            id = "ET-REQ-013";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-02";
            fuentesSecundarias = "NEED-02; NEED-10; UC-02; UC-08; CTX-04";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-05; OPEN-05; OPEN-09; OPEN-12";
        }
        @Rationale {
            text = "Formaliza la salida de frontera FL-02 hacia el operador, diferenciándola de la activación local (ET-REQ-012) y armonizando el atributo estadoCalidad declarado en el modelo de Caja Negra (Nota AUD-08).";
        }
        @Issue {
            text = "AP-05: Tiempo máximo de notificación remota";
        }
    }

    requirement <'ET-REQ-014'> plazoNotificacionRemota : RequisitoRendimiento {
        doc /* La Plataforma EcoTráfico-IoT deberá entregar las alertas remotas al operador del centro de control dentro del plazo máximo de notificación remota que aprueben los interesados (TBD), independiente del límite de activación local menor a 500 ms. */
        @TrazaW1 {
            id = "ET-REQ-014";
            tipo = "Rendimiento/Tiempo";
            prioridad = "Alta";
            fuentePrimaria = "FL-02; NEED-02";
            fuentesSecundarias = "UC-02; CTX-04";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "AP-05; OPEN-05; OPEN-09";
        }
        @Rationale {
            text = "Registra la obligación temporal pendiente de la entrega remota para evitar asumir erróneamente que el criterio local (< 500 ms) aplica al transporte remoto (AP-05 / OPEN-05).";
        }
        @Issue {
            text = "AP-05: Tiempo máximo de notificación remota";
        }
    }

    requirement <'ET-REQ-015'> formatoEntregaInformacion : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá entregar los resultados de las consultas integradas (ET-REQ-001) e históricas (ET-REQ-003) en el formato estructurado que se apruebe (TBD). */
        @TrazaW1 {
            id = "ET-REQ-015";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-03";
            fuentesSecundarias = "NEED-01; NEED-03; UC-01; UC-03; CTX-04; CTX-05";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "OPEN-12";
        }
        @Rationale {
            text = "Especifica únicamente el formato de la salida de frontera FL-03; el contenido de las consultas se cubre en ET-REQ-001 y ET-REQ-003. Excluye NEED-09 por pertenecer a fase futura (AUD-01).";
        }
    }

    requirement <'ET-REQ-016'> recepcionSolicitudesConsulta : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá recibir y validar las solicitudes de consulta parametrizadas por zona, periodo y variables enviadas por el operador o el analista, rechazando explícitamente aquellas cuyos parámetros estén fuera del alcance o rango temporal habilitado. */
        @TrazaW1 {
            id = "ET-REQ-016";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-04";
            fuentesSecundarias = "NEED-01; NEED-03; UC-01; UC-03; CTX-04; CTX-05";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-03; OPEN-01; OPEN-14";
        }
        @Rationale {
            text = "Formaliza la interfaz de entrada FL-04 y las validaciones de contorno observables descritas en las alternativas y excepciones de UC-01 y UC-03. (El control de acceso se cubre en ET-REQ-009).";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
    }

    requirement <'ET-REQ-017'> recepcionSolicitudesPublicas : RequisitoInterfaz {
        doc /* Condicionada a la aprobación de la política institucional de publicación, la Plataforma EcoTráfico-IoT deberá recibir solicitudes públicas de consulta para una zona o corredor monitoreado mediante el canal aprobado. */
        @TrazaW1 {
            id = "ET-REQ-017";
            tipo = "Interfaz";
            prioridad = "Media";
            fuentePrimaria = "FL-05";
            fuentesSecundarias = "FL-06; NEED-04; UC-04; CTX-06; CTX-13";
            fase = "Primera fase condicionada";
            estado = "Pendiente de validación";
            asuntosPendientes = "AP-03; AP-08; OPEN-01; OPEN-08";
        }
        @Rationale {
            text = "Cubre la entrada ciudadana FL-05 que complementa la salida pública FL-06 especificada en ET-REQ-004, manteniéndose condicionada hasta aprobar canal, agregación y política de publicación/privacidad. (El control de acceso se cubre en ET-REQ-009).";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
        @Issue {
            text = "AP-08: Canal y política de publicación ciudadana (y privacidad)";
        }
    }

    requirement <'ET-REQ-018'> recepcionConsultasTecnicas : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá recibir del personal técnico solicitudes de consulta de estado, incidencias, diagnóstico y acciones de mantenimiento, limitando cualquier acción remota al alcance aprobado. */
        @TrazaW1 {
            id = "ET-REQ-018";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-07";
            fuentesSecundarias = "NEED-05; NEED-08; UC-05; CTX-07";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-02; OPEN-06";
        }
        @Rationale {
            text = "Formaliza la entrada de frontera FL-07 complementando el reporte técnico de ET-REQ-005. (El control de acceso se cubre en ET-REQ-009). Nota AUD-05: en Caja Negra FL-07 carece de flujo de salida explícito para la respuesta hacia el personal técnico; el alcance de control remoto permanece pendiente.";
        }
        @Issue {
            text = "AP-02: Significado exacto de «50 lecturas» y política de desbordamiento";
        }
    }

    requirement <'ET-REQ-019'> interfazConectividad : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá recibir desde la infraestructura externa de conectividad el estado de disponibilidad del enlace y las confirmaciones de entrega o sincronización mediante una interfaz desacoplada, sin depender de un proveedor ni de una tecnología de comunicación propietarios. */
        @TrazaW1 {
            id = "ET-REQ-019";
            tipo = "Interfaz";
            prioridad = "Alta";
            fuentePrimaria = "FL-08";
            fuentesSecundarias = "NEED-02; NEED-05; NEED-08; UC-02; UC-05; MOE-03; CTX-11";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-02; OPEN-06; OPEN-09; OPEN-12";
        }
        @Rationale {
            text = "Formaliza la dependencia externa FL-08 respetando DEC-04 y OPEN-09 (sin seleccionar proveedor ni protocolo). Nota AUD-05: en Caja Negra no existe flujo explícito de salida hacia conectividad para los datos y alertas en tránsito.";
        }
        @Issue {
            text = "AP-02: Significado exacto de «50 lecturas» y política de desbordamiento";
        }
    }

    requirement <'ET-REQ-020'> sincronizacionAutomatica : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá sincronizar automáticamente las lecturas retenidas localmente al restablecerse la conectividad externa, absteniéndose de declarar la recuperación completa hasta recibir confirmación de entrega de los registros pendientes. */
        @TrazaW1 {
            id = "ET-REQ-020";
            tipo = "Funcional";
            prioridad = "Alta";
            fuentePrimaria = "FL-08; NEED-08; UC-05";
            fuentesSecundarias = "MOE-03; CTX-11";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-02; OPEN-06; OPEN-09; OPEN-12";
        }
        @Rationale {
            text = "Separa atómicamente la sincronización y confirmación de recuperación derivadas de ET-REQ-007. Depende de la interfaz FL-08 (ET-REQ-019); política de desbordamiento, orden, duplicidad y definición de confirmación válida siguen pendientes.";
        }
        @Issue {
            text = "AP-02: Significado exacto de «50 lecturas» y política de desbordamiento";
        }
    }

    requirement <'ET-REQ-021'> continuidadOperacionLocal : RequisitoCalidad {
        doc /* La Plataforma EcoTráfico-IoT deberá mantener operativos sus servicios locales de recepción de observaciones y activación de alertas ambientales ante la interrupción o indisponibilidad de la infraestructura externa de conectividad. */
        @TrazaW1 {
            id = "ET-REQ-021";
            tipo = "Calidad";
            prioridad = "Alta";
            fuentePrimaria = "FL-08; UC-02; UC-05";
            fuentesSecundarias = "NEED-02; NEED-05; MOE-01; MOE-03; CTX-11";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-05; OPEN-09";
        }
        @Rationale {
            text = "Separa como requisito verificable de confiabilidad/continuidad el comportamiento offline referido en ET-REQ-002 (alternativa A2 de UC-02 y paso 2 de UC-05), complementando la retención de ET-REQ-007.";
        }
        @Issue {
            text = "AP-05: Tiempo máximo de notificación remota";
        }
    }

    requirement <'ET-REQ-022'> entregaEstadoCalidad : RequisitoInterfaz {
        doc /* La Plataforma EcoTráfico-IoT deberá entregar al administrador de plataforma el estado de calidad e integridad de los registros (disponibilidad, completitud, oportunidad y validez) junto con el detalle identificable de registros inválidos, incompletos, atrasados, ausentes o no evaluados. */
        @TrazaW1 {
            id = "ET-REQ-022";
            tipo = "Interfaz";
            prioridad = "Media";
            fuentePrimaria = "FL-09";
            fuentesSecundarias = "NEED-06; UC-06; MOE-04; CTX-08";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "AP-04; OPEN-02; OPEN-12";
        }
        @Rationale {
            text = "Formaliza la salida de frontera FL-09 y sus atributos en Caja Negra (EstadoCalidadInformacion). Concentra la exposición de los indicadores de calidad, complementando la clasificación de ET-REQ-006. (El control de acceso se cubre en ET-REQ-009). Excluye MOE-06 por ser fase futura (AUD-02).";
        }
        @Issue {
            text = "AP-04: Escala ICA, fuente y método de material particulado";
        }
    }

    requirement <'ET-REQ-023'> retencionHistorica : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá conservar los registros históricos junto con su unidad, marca temporal, ubicación espacial y estado de calidad durante el horizonte de retención y calendario de conservación que apruebe la institución (TBD). */
        @TrazaW1 {
            id = "ET-REQ-023";
            tipo = "Restricción";
            prioridad = "Alta";
            fuentePrimaria = "NEED-03; UC-03";
            fuentesSecundarias = "FL-03; MOE-04";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "OPEN-12; OPEN-14";
        }
        @Rationale {
            text = "Cubre la obligación de retención histórica separada de ET-REQ-003 sin inventar plazos ni capacidad de almacenamiento, dejando pendiente el calendario formal (OPEN-14).";
        }
    }

    requirement <'ET-REQ-024'> inmutabilidadRegistros : RequisitoCalidad {
        doc /* La Plataforma EcoTráfico-IoT deberá preservar los registros originales recibidos sin sobrescritura silenciosa al clasificar estados de calidad o gestionar correcciones posteriores. */
        @TrazaW1 {
            id = "ET-REQ-024";
            tipo = "Calidad";
            prioridad = "Media";
            fuentePrimaria = "NEED-06; UC-06";
            fuentesSecundarias = "FL-09";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "OPEN-12";
        }
        @Rationale {
            text = "Separa atómicamente la condición de integridad y trazabilidad derivada de ET-REQ-006 (criterio de aceptación de UC-06). El procedimiento formal de corrección y auditoría sigue pendiente (OPEN-12).";
        }
    }

    requirement <'ET-REQ-025'> registroIncidenciasCalidad : RequisitoFuncional {
        doc /* La Plataforma EcoTráfico-IoT deberá permitir al administrador de plataforma registrar o derivar incidencias asociadas a anomalías o discrepancias de calidad detectadas en los registros, conforme al procedimiento autorizado. */
        @TrazaW1 {
            id = "ET-REQ-025";
            tipo = "Funcional";
            prioridad = "Media";
            fuentePrimaria = "NEED-06; UC-06";
            fuentesSecundarias = "FL-09";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "OPEN-12";
        }
        @Rationale {
            text = "Separa atómicamente la gestión de incidencias de calidad derivada de ET-REQ-006 (paso 5 de UC-06). (El control de acceso se cubre en ET-REQ-009). Las reglas de calidad por variable y el flujo formal de derivación siguen pendientes (OPEN-12).";
        }
    }

    requirement <'ET-REQ-026'> limiteConsumoElectrico : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá operar sin superar un consumo eléctrico máximo de 1.5 W bajo el perfil operacional, los estados de carga y el punto de medición que se aprueben (TBD). */
        @TrazaW1 {
            id = "ET-REQ-026";
            tipo = "Restricción";
            prioridad = "Media";
            fuentePrimaria = "NEED-07";
            fuentesSecundarias = "UC-05";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "AP-07; OPEN-07";
        }
        @Rationale {
            text = "Incorpora la restricción energética explícita del caso (1.5 W) ausente en ET-REQ-001 a ET-REQ-009. Se clasifica como restricción (no MoE) conservando la prioridad Media de NEED-07 y sin precisar si es potencia pico, promedio o continua hasta cerrar AP-07.";
        }
        attribute consumoElectrico_W : Real;
        require constraint {
            consumoElectrico_W <= 1.5
        }
        @Issue {
            text = "AP-07: Perfil operacional al que aplica 1.5 W";
        }
    }

    requirement <'ET-REQ-027'> alimentacionAutonoma : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá operar de forma autónoma mediante energía solar y respaldo en baterías, sin depender de conexión continua a la red eléctrica externa. */
        @TrazaW1 {
            id = "ET-REQ-027";
            tipo = "Restricción";
            prioridad = "Media";
            fuentePrimaria = "NEED-07";
            fuentesSecundarias = "UC-05";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "AP-07; OPEN-07";
        }
        @Rationale {
            text = "Separa atómicamente la condición de autonomía energética respecto del límite numérico de 1.5 W (ET-REQ-026), sin dimensionar ni especificar componentes internos; la autonomía mínima sin insolación sigue pendiente (AP-07).";
        }
        @Issue {
            text = "AP-07: Perfil operacional al que aplica 1.5 W";
        }
    }

    requirement <'ET-REQ-028'> operacionEntornoExterior : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá operar en condiciones de entorno exterior vial urbano conforme a las especificaciones ambientales y de exposición que apruebe la institución para las zonas piloto (TBD). */
        @TrazaW1 {
            id = "ET-REQ-028";
            tipo = "Restricción";
            prioridad = "Media";
            fuentePrimaria = "NEED-05; CTX-02; CTX-03";
            fuentesSecundarias = "UC-05";
            fase = "Primera fase";
            estado = "Pendiente de validación";
            asuntosPendientes = "AP-03; OPEN-01";
        }
        @Rationale {
            text = "Recoge la condición externa explícita de operación exterior indicada en NEED-05, sin inventar grados de protección ni rangos térmicos no aprobados por los interesados.";
        }
        @Issue {
            text = "AP-03: Número y ubicación de intersecciones piloto";
        }
    }

    requirement <'ET-REQ-029'> decisionHumanaMedidasViales : RequisitoRestriccion {
        doc /* La Plataforma EcoTráfico-IoT deberá limitar su operación de primera fase a informar, clasificar eventos y emitir alertas contextualizadas, sin ejecutar automáticamente desvíos vehiculares ni medidas de control vial. */
        @TrazaW1 {
            id = "ET-REQ-029";
            tipo = "Restricción";
            prioridad = "Alta";
            fuentePrimaria = "NEED-10; CTX-10";
            fuentesSecundarias = "UC-08; FL-02; FL-03";
            fase = "Primera fase";
            estado = "Candidato";
            asuntosPendientes = "OPEN-11";
        }
        @Rationale {
            text = "Separa como restricción de gobernanza atómica la regla 7 de Caja Negra derivada de ET-REQ-008, preservando la competencia de decisión de la autoridad de tránsito (OPEN-11).";
        }
    }

    requirement <'ET-REQ-030'> interfazAnaliticaFutura : RequisitoInterfaz {
        doc /* Para una fase evolutiva posterior (fuera del compromiso de primera fase), la Plataforma EcoTráfico-IoT deberá proveer una interfaz externa desacoplada para entregar al futuro servicio de analítica o IA datos históricos estructurados, consistentes, sincronizados y trazables, sin que la indisponibilidad de dicho servicio afecte la operación de primera fase. */
        @TrazaW1 {
            id = "ET-REQ-030";
            tipo = "Interfaz";
            prioridad = "Media";
            fuentePrimaria = "FL-10; NEED-09; UC-07";
            fuentesSecundarias = "MOE-06; CTX-12";
            fase = "Futura";
            estado = "Pendiente de validación";
            asuntosPendientes = "OPEN-10; OPEN-12; OPEN-14";
        }
        @Rationale {
            text = "Traza FL-10 y CTX-12 exclusivamente como requisito evolutivo futuro sin comprometer predicción a 30 min ni recomendaciones en primera fase, respetando la prioridad Media de NEED-09 y manteniendo MOE-06 fuera de UC-03 y UC-06 (AUD-02).";
        }
    }

    // ------------------------------------------------------------
    // Derivación: necesidades B1 -> ET-REQ según Fuente_Primaria y
    // Fuentes_Secundarias del catálogo W1; MoE B4 -> ET-REQ según la
    // columna MoE de 02_caja_blanca/data/10_trazabilidad_W1.csv.
    // ------------------------------------------------------------
    #derivation connection derivacionNeed01 {
        end #original ::> NEED01_InformacionIntegrada;
        end #derive ::> 'ET-REQ-001';
        end #derive ::> 'ET-REQ-010';
        end #derive ::> 'ET-REQ-011';
        end #derive ::> 'ET-REQ-015';
        end #derive ::> 'ET-REQ-016';
    }
    #derivation connection derivacionNeed02 {
        end #original ::> NEED02_AvisosOportunos;
        end #derive ::> 'ET-REQ-002';
        end #derive ::> 'ET-REQ-008';
        end #derive ::> 'ET-REQ-010';
        end #derive ::> 'ET-REQ-012';
        end #derive ::> 'ET-REQ-013';
        end #derive ::> 'ET-REQ-014';
        end #derive ::> 'ET-REQ-019';
        end #derive ::> 'ET-REQ-021';
    }
    #derivation connection derivacionNeed03 {
        end #original ::> NEED03_HistoricosTrazables;
        end #derive ::> 'ET-REQ-003';
        end #derive ::> 'ET-REQ-015';
        end #derive ::> 'ET-REQ-016';
        end #derive ::> 'ET-REQ-023';
    }
    #derivation connection derivacionNeed04 {
        end #original ::> NEED04_InformacionPublica;
        end #derive ::> 'ET-REQ-004';
        end #derive ::> 'ET-REQ-017';
    }
    #derivation connection derivacionNeed11 {
        end #original ::> NEED11_AccesoPrivacidad;
        end #derive ::> 'ET-REQ-004';
        end #derive ::> 'ET-REQ-009';
    }
    #derivation connection derivacionNeed05 {
        end #original ::> NEED05_EstadoContinuidad;
        end #derive ::> 'ET-REQ-005';
        end #derive ::> 'ET-REQ-018';
        end #derive ::> 'ET-REQ-019';
        end #derive ::> 'ET-REQ-021';
        end #derive ::> 'ET-REQ-028';
    }
    #derivation connection derivacionNeed06 {
        end #original ::> NEED06_CalidadInformacion;
        end #derive ::> 'ET-REQ-006';
        end #derive ::> 'ET-REQ-022';
        end #derive ::> 'ET-REQ-024';
        end #derive ::> 'ET-REQ-025';
    }
    #derivation connection derivacionNeed08 {
        end #original ::> NEED08_ConservacionSincronizacion;
        end #derive ::> 'ET-REQ-007';
        end #derive ::> 'ET-REQ-018';
        end #derive ::> 'ET-REQ-019';
        end #derive ::> 'ET-REQ-020';
    }
    #derivation connection derivacionNeed10 {
        end #original ::> NEED10_CriticidadCongestion;
        end #derive ::> 'ET-REQ-008';
        end #derive ::> 'ET-REQ-010';
        end #derive ::> 'ET-REQ-013';
        end #derive ::> 'ET-REQ-029';
    }
    #derivation connection derivacionNeed07 {
        end #original ::> NEED07_AutonomiaConsumo;
        end #derive ::> 'ET-REQ-026';
        end #derive ::> 'ET-REQ-027';
    }
    #derivation connection derivacionNeed09 {
        end #original ::> NEED09_DatosParaAnalitica;
        end #derive ::> 'ET-REQ-030';
    }
    #derivation connection derivacionMoe04 {
        end #original ::> MOE04;
        end #derive ::> 'ET-REQ-001';
        end #derive ::> 'ET-REQ-003';
        end #derive ::> 'ET-REQ-006';
        end #derive ::> 'ET-REQ-022';
        end #derive ::> 'ET-REQ-023';
    }
    #derivation connection derivacionMoe05 {
        end #original ::> MOE05;
        end #derive ::> 'ET-REQ-001';
        end #derive ::> 'ET-REQ-003';
        end #derive ::> 'ET-REQ-004';
        end #derive ::> 'ET-REQ-008';
    }
    #derivation connection derivacionMoe03 {
        end #original ::> MOE03;
        end #derive ::> 'ET-REQ-007';
        end #derive ::> 'ET-REQ-019';
        end #derive ::> 'ET-REQ-020';
        end #derive ::> 'ET-REQ-021';
    }
    #derivation connection derivacionMoe07 {
        end #original ::> MOE07;
        end #derive ::> 'ET-REQ-008';
    }
    #derivation connection derivacionMoe02 {
        end #original ::> MOE02;
        end #derive ::> 'ET-REQ-011';
    }
    #derivation connection derivacionMoe01 {
        end #original ::> MOE01;
        end #derive ::> 'ET-REQ-012';
        end #derive ::> 'ET-REQ-021';
    }
    #derivation connection derivacionMoe06 {
        end #original ::> MOE06;
        end #derive ::> 'ET-REQ-030';
    }

    // ------------------------------------------------------------
    // Trazabilidad a los casos de uso B2 (fuente primaria o secundaria).
    // Los flujos FL y los elementos CTX no tienen nombre propio en el
    // modelo de caja negra; se conservan como texto en @TrazaW1.
    // ------------------------------------------------------------
    dependency trazaUc01 from 'ET-REQ-001', 'ET-REQ-010', 'ET-REQ-011', 'ET-REQ-015', 'ET-REQ-016' to UC01_ConsultarCondicionesIntegradas;
    dependency trazaUc02 from 'ET-REQ-002', 'ET-REQ-010', 'ET-REQ-012', 'ET-REQ-013', 'ET-REQ-014', 'ET-REQ-019', 'ET-REQ-021' to UC02_RecibirGestionarAlertaUmbral;
    dependency trazaUc03 from 'ET-REQ-003', 'ET-REQ-015', 'ET-REQ-016', 'ET-REQ-023' to UC03_ConsultarHistoricosTendencias;
    dependency trazaUc04 from 'ET-REQ-004', 'ET-REQ-009', 'ET-REQ-017' to UC04_ConsultarInformacionPublica;
    dependency trazaUc05 from 'ET-REQ-005', 'ET-REQ-007', 'ET-REQ-018', 'ET-REQ-019', 'ET-REQ-020', 'ET-REQ-021', 'ET-REQ-026', 'ET-REQ-027', 'ET-REQ-028' to UC05_GestionarContinuidadSincronizacion;
    dependency trazaUc06 from 'ET-REQ-006', 'ET-REQ-009', 'ET-REQ-022', 'ET-REQ-024', 'ET-REQ-025' to UC06_RevisarCalidadEstadoInformacion;
    dependency trazaUc07 from 'ET-REQ-030' to UC07_ObtenerDatosPreparadosParaPrediccion;
    dependency trazaUc08 from 'ET-REQ-008', 'ET-REQ-010', 'ET-REQ-013', 'ET-REQ-029' to UC08_RevisarCondicionCongestionCritica;

    // ------------------------------------------------------------
    // Verificación (09_matriz_verificacion_W1.csv)
    // ------------------------------------------------------------
    verification def VerificacionRequisitoW1 {
        subject soi : PlataformaEcoTrafico;
        doc /* Caso de verificación de un requisito W1 sobre el SoI. */
    }

    verification <'VC-001'> vcEtReq001 : VerificacionRequisitoW1 {
        doc /* Se muestran las cinco variables con valor, unidad, tiempo, ubicación y estado; lo parcial o ausente no se presenta como normal. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-001";
            condiciones = "Actor autorizado consulta una zona y periodo con datos completos, parciales y ausentes.";
            criterioAceptacion = "Se muestran las cinco variables con valor, unidad, tiempo, ubicación y estado; lo parcial o ausente no se presenta como normal.";
            evidenciaPrevista = "Capturas y registro de la demostración";
            estado = "Planificado";
            asuntosPendientes = "AP-03; AP-04; AP-08";
        }
        objective {
            verify 'ET-REQ-001';
        }
    }

    verification <'VC-002'> vcEtReq002 : VerificacionRequisitoW1 {
        doc /* Hay alerta solo con dato válido sobre CO₂ 1000 ppm, 38 °C o ICA 150, con todos los campos exigidos. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-002";
            condiciones = "Valores bajo, igual y sobre cada umbral, más datos inválidos y ausentes.";
            criterioAceptacion = "Hay alerta solo con dato válido sobre CO₂ 1000 ppm, 38 °C o ICA 150, con todos los campos exigidos.";
            evidenciaPrevista = "Registro de casos de prueba";
            estado = "Planificado";
            asuntosPendientes = "AP-04; OPEN-03; OPEN-12";
        }
        objective {
            verify 'ET-REQ-002';
        }
    }

    verification <'VC-003'> vcEtReq003 : VerificacionRequisitoW1 {
        doc /* Las series se comparan conservando tiempo y ubicación, y declaran vacíos y diferencias de cobertura. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-003";
            condiciones = "Históricos de varias zonas y periodos, con vacíos conocidos.";
            criterioAceptacion = "Las series se comparan conservando tiempo y ubicación, y declaran vacíos y diferencias de cobertura.";
            evidenciaPrevista = "Capturas e informe de la consulta";
            estado = "Planificado";
            asuntosPendientes = "AP-03; OPEN-14";
        }
        objective {
            verify 'ET-REQ-003';
        }
    }

    verification <'VC-004'> vcEtReq004 : VerificacionRequisitoW1 {
        doc /* Se publica solo información agregada y autorizada, con marca temporal y antigüedad; criterio de comprensión TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-004";
            condiciones = "Publicación de una zona con datos recientes y antiguos, según la política aprobada.";
            criterioAceptacion = "Se publica solo información agregada y autorizada, con marca temporal y antigüedad; criterio de comprensión TBD.";
            evidenciaPrevista = "Capturas de la vista pública";
            estado = "Bloqueado";
            asuntosPendientes = "AP-08";
        }
        objective {
            verify 'ET-REQ-004';
        }
    }

    verification <'VC-005'> vcEtReq005 : VerificacionRequisitoW1 {
        doc /* Se informa continuidad, lecturas pendientes e incidencias del catálogo aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-005";
            condiciones = "Personal técnico autorizado, con pérdida de conectividad e incidencia simuladas.";
            criterioAceptacion = "Se informa continuidad, lecturas pendientes e incidencias del catálogo aprobado (TBD).";
            evidenciaPrevista = "Registro de la demostración";
            estado = "Bloqueado";
            asuntosPendientes = "AP-02; OPEN-06";
        }
        objective {
            verify 'ET-REQ-005';
        }
    }

    verification <'VC-006'> vcEtReq006 : VerificacionRequisitoW1 {
        doc /* Cada registro recibe el estado que fijan las reglas de calidad (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-006";
            condiciones = "Conjunto de registros con un caso preparado por cada estado.";
            criterioAceptacion = "Cada registro recibe el estado que fijan las reglas de calidad (TBD).";
            evidenciaPrevista = "Tabla de resultados esperados y obtenidos";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-006';
        }
    }

    verification <'VC-007'> vcEtReq007 : VerificacionRequisitoW1 {
        doc /* Se detecta la pérdida y se retienen al menos 50 lecturas con tiempo y origen; unidad de lectura TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-007";
            condiciones = "Interrupción del enlace mientras se generan lecturas.";
            criterioAceptacion = "Se detecta la pérdida y se retienen al menos 50 lecturas con tiempo y origen; unidad de lectura TBD.";
            evidenciaPrevista = "Registro antes, durante y después del corte";
            estado = "Bloqueado";
            asuntosPendientes = "AP-02";
        }
        objective {
            verify 'ET-REQ-007';
        }
    }

    verification <'VC-008'> vcEtReq008 : VerificacionRequisitoW1 {
        doc /* Flujo > 25 es congestión alta; la condición crítica se declara únicamente si ambas condiciones son simultáneas y con datos válidos, y no en los demás casos. Mala calidad y ventana: TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-008";
            condiciones = "Flujo bajo, igual y sobre 25 veh/min; congestión alta y mala calidad del aire simultáneas y no simultáneas; datos válidos, inválidos y ausentes.";
            criterioAceptacion = "Flujo > 25 es congestión alta; la condición crítica se declara únicamente si ambas condiciones son simultáneas y con datos válidos, y no en los demás casos. Mala calidad y ventana: TBD.";
            evidenciaPrevista = "Registro de casos de prueba";
            estado = "Bloqueado";
            asuntosPendientes = "AP-01; AP-04; AP-06";
        }
        objective {
            verify 'ET-REQ-008';
        }
    }

    verification <'VC-009'> vcEtReq009 : VerificacionRequisitoW1 {
        doc /* Se accede solo a lo autorizado por la matriz de permisos (TBD) y los accesos restringidos quedan auditados. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-009";
            condiciones = "Usuarios de cada perfil intentan operaciones permitidas y no permitidas.";
            criterioAceptacion = "Se accede solo a lo autorizado por la matriz de permisos (TBD) y los accesos restringidos quedan auditados.";
            evidenciaPrevista = "Registro de accesos y auditoría";
            estado = "Bloqueado";
            asuntosPendientes = "AP-08";
        }
        objective {
            verify 'ET-REQ-009';
        }
    }

    verification <'VC-010'> vcEtReq010 : VerificacionRequisitoW1 {
        doc /* Cada observación se recibe con unidad, marca temporal y referencia espacial. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-010";
            condiciones = "Ingreso de observaciones de las cinco variables en la zona monitoreada.";
            criterioAceptacion = "Cada observación se recibe con unidad, marca temporal y referencia espacial.";
            evidenciaPrevista = "Registro de observaciones recibidas";
            estado = "Planificado";
            asuntosPendientes = "AP-03; AP-04";
        }
        objective {
            verify 'ET-REQ-010';
        }
    }

    verification <'VC-011'> vcEtReq011 : VerificacionRequisitoW1 {
        doc /* Intervalo de 5 s entre marcas temporales válidas; tolerancia TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-011";
            condiciones = "Operación continua bajo el perfil acordado.";
            criterioAceptacion = "Intervalo de 5 s entre marcas temporales válidas; tolerancia TBD.";
            evidenciaPrevista = "Registro de marcas temporales";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-011';
        }
    }

    verification <'VC-012'> vcEtReq012 : VerificacionRequisitoW1 {
        doc /* Activación local en menos de 500 ms; puntos de inicio y fin TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-012";
            condiciones = "Eventos controlados sobre umbral bajo el perfil de carga aprobado.";
            criterioAceptacion = "Activación local en menos de 500 ms; puntos de inicio y fin TBD.";
            evidenciaPrevista = "Mediciones de tiempo por evento";
            estado = "Bloqueado";
            asuntosPendientes = "AP-05";
        }
        objective {
            verify 'ET-REQ-012';
        }
    }

    verification <'VC-013'> vcEtReq013 : VerificacionRequisitoW1 {
        doc /* El operador recibe cada alerta válida con todos los campos exigidos. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-013";
            condiciones = "Alertas ambientales y críticas con el canal remoto habilitado.";
            criterioAceptacion = "El operador recibe cada alerta válida con todos los campos exigidos.";
            evidenciaPrevista = "Registro de envío y recepción";
            estado = "Planificado";
            asuntosPendientes = "AP-05; OPEN-09";
        }
        objective {
            verify 'ET-REQ-013';
        }
    }

    verification <'VC-014'> vcEtReq014 : VerificacionRequisitoW1 {
        doc /* Entrega dentro del plazo máximo aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-014";
            condiciones = "Envío remoto de alertas con medición de tiempo.";
            criterioAceptacion = "Entrega dentro del plazo máximo aprobado (TBD).";
            evidenciaPrevista = "Mediciones de entrega";
            estado = "Bloqueado";
            asuntosPendientes = "AP-05";
        }
        objective {
            verify 'ET-REQ-014';
        }
    }

    verification <'VC-015'> vcEtReq015 : VerificacionRequisitoW1 {
        doc /* La salida cumple el formato estructurado aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::inspect;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-015";
            condiciones = "Resultados de consultas integradas e históricas.";
            criterioAceptacion = "La salida cumple el formato estructurado aprobado (TBD).";
            evidenciaPrevista = "Muestra de salida revisada";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-015';
        }
    }

    verification <'VC-016'> vcEtReq016 : VerificacionRequisitoW1 {
        doc /* Se aceptan las solicitudes válidas y se rechazan explícitamente las que estén fuera de alcance o de rango temporal; alcance del piloto y rango temporal TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-016";
            condiciones = "Solicitudes con parámetros válidos, fuera de alcance y fuera de rango temporal.";
            criterioAceptacion = "Se aceptan las solicitudes válidas y se rechazan explícitamente las que estén fuera de alcance o de rango temporal; alcance del piloto y rango temporal TBD.";
            evidenciaPrevista = "Registro de solicitudes y respuestas";
            estado = "Bloqueado";
            asuntosPendientes = "AP-03; OPEN-14";
        }
        objective {
            verify 'ET-REQ-016';
        }
    }

    verification <'VC-017'> vcEtReq017 : VerificacionRequisitoW1 {
        doc /* La solicitud de una zona o corredor se recibe por el canal aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-017";
            condiciones = "Solicitud pública por el canal aprobado.";
            criterioAceptacion = "La solicitud de una zona o corredor se recibe por el canal aprobado (TBD).";
            evidenciaPrevista = "Registro de la demostración";
            estado = "Bloqueado";
            asuntosPendientes = "AP-08";
        }
        objective {
            verify 'ET-REQ-017';
        }
    }

    verification <'VC-018'> vcEtReq018 : VerificacionRequisitoW1 {
        doc /* Se reciben las consultas y se limitan las acciones remotas al alcance aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-018";
            condiciones = "Personal técnico envía consultas y acciones dentro y fuera del alcance.";
            criterioAceptacion = "Se reciben las consultas y se limitan las acciones remotas al alcance aprobado (TBD).";
            evidenciaPrevista = "Registro de solicitudes";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-06";
        }
        objective {
            verify 'ET-REQ-018';
        }
    }

    verification <'VC-019'> vcEtReq019 : VerificacionRequisitoW1 {
        doc /* Se reciben disponibilidad y confirmaciones sin exigir proveedor ni tecnología propietarios, y la sustitución no cambia el contenido intercambiado. Especificación de la interfaz y criterio de desacoplamiento: TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::inspect;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-019";
            condiciones = "Revisión de la especificación de la interfaz y análisis del efecto de sustituir el proveedor o la tecnología de comunicación.";
            criterioAceptacion = "Se reciben disponibilidad y confirmaciones sin exigir proveedor ni tecnología propietarios, y la sustitución no cambia el contenido intercambiado. Especificación de la interfaz y criterio de desacoplamiento: TBD.";
            evidenciaPrevista = "Informe de inspección y análisis de sustitución";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-09";
        }
        objective {
            verify 'ET-REQ-019';
        }
    }

    verification <'VC-020'> vcEtReq020 : VerificacionRequisitoW1 {
        doc /* Sincroniza automáticamente y no declara recuperación completa sin una confirmación válida de todos los pendientes; definición de confirmación válida TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-020";
            condiciones = "Restablecer el enlace con lecturas pendientes y confirmaciones parciales y completas.";
            criterioAceptacion = "Sincroniza automáticamente y no declara recuperación completa sin una confirmación válida de todos los pendientes; definición de confirmación válida TBD.";
            evidenciaPrevista = "Registro de sincronización";
            estado = "Bloqueado";
            asuntosPendientes = "AP-02; OPEN-12";
        }
        objective {
            verify 'ET-REQ-020';
        }
    }

    verification <'VC-021'> vcEtReq021 : VerificacionRequisitoW1 {
        doc /* La recepción de observaciones y las alertas locales siguen operativas durante el corte. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-021";
            condiciones = "Corte del enlace externo y eventos sobre umbral.";
            criterioAceptacion = "La recepción de observaciones y las alertas locales siguen operativas durante el corte.";
            evidenciaPrevista = "Registro del periodo sin conectividad";
            estado = "Planificado";
            asuntosPendientes = "OPEN-09";
        }
        objective {
            verify 'ET-REQ-021';
        }
    }

    verification <'VC-022'> vcEtReq022 : VerificacionRequisitoW1 {
        doc /* Ve los cuatro indicadores y el detalle de inválidos, incompletos, atrasados, ausentes y no evaluados. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-022";
            condiciones = "Administrador consulta registros con los distintos estados de calidad.";
            criterioAceptacion = "Ve los cuatro indicadores y el detalle de inválidos, incompletos, atrasados, ausentes y no evaluados.";
            evidenciaPrevista = "Capturas de la consulta";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-022';
        }
    }

    verification <'VC-023'> vcEtReq023 : VerificacionRequisitoW1 {
        doc /* Se conservan con sus metadatos durante el plazo aprobado (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::inspect;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-023";
            condiciones = "Revisión de históricos contra el calendario de conservación.";
            criterioAceptacion = "Se conservan con sus metadatos durante el plazo aprobado (TBD).";
            evidenciaPrevista = "Informe de inspección";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-14";
        }
        objective {
            verify 'ET-REQ-023';
        }
    }

    verification <'VC-024'> vcEtReq024 : VerificacionRequisitoW1 {
        doc /* El registro original permanece sin cambios. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-024";
            condiciones = "Clasificar y corregir registros de prueba.";
            criterioAceptacion = "El registro original permanece sin cambios.";
            evidenciaPrevista = "Comparación antes y después";
            estado = "Planificado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-024';
        }
    }

    verification <'VC-025'> vcEtReq025 : VerificacionRequisitoW1 {
        doc /* Puede registrar o derivar la incidencia según el procedimiento (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-025";
            condiciones = "Administrador detecta una anomalía de calidad.";
            criterioAceptacion = "Puede registrar o derivar la incidencia según el procedimiento (TBD).";
            evidenciaPrevista = "Registro de la incidencia";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-12";
        }
        objective {
            verify 'ET-REQ-025';
        }
    }

    verification <'VC-026'> vcEtReq026 : VerificacionRequisitoW1 {
        doc /* Consumo no mayor de 1.5 W; perfil TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-026";
            condiciones = "Medición bajo el perfil, estados de carga y punto aprobados.";
            criterioAceptacion = "Consumo no mayor de 1.5 W; perfil TBD.";
            evidenciaPrevista = "Informe de medición de potencia";
            estado = "Bloqueado";
            asuntosPendientes = "AP-07";
        }
        objective {
            verify 'ET-REQ-026';
        }
    }

    verification <'VC-027'> vcEtReq027 : VerificacionRequisitoW1 {
        doc /* Opera con energía solar y baterías; autonomía mínima TBD. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-027";
            condiciones = "Operación sin red eléctrica externa, con y sin insolación.";
            criterioAceptacion = "Opera con energía solar y baterías; autonomía mínima TBD.";
            evidenciaPrevista = "Registro de operación autónoma";
            estado = "Bloqueado";
            asuntosPendientes = "AP-07";
        }
        objective {
            verify 'ET-REQ-027';
        }
    }

    verification <'VC-028'> vcEtReq028 : VerificacionRequisitoW1 {
        doc /* Opera conforme a las especificaciones ambientales aprobadas (TBD). */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::test;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-028";
            condiciones = "Exposición a las condiciones exteriores aprobadas para el piloto.";
            criterioAceptacion = "Opera conforme a las especificaciones ambientales aprobadas (TBD).";
            evidenciaPrevista = "Informe de prueba ambiental";
            estado = "Bloqueado";
            asuntosPendientes = "AP-03";
        }
        objective {
            verify 'ET-REQ-028';
        }
    }

    verification <'VC-029'> vcEtReq029 : VerificacionRequisitoW1 {
        doc /* No ejecuta automáticamente desvíos ni medidas de control vial. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::demo;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-029";
            condiciones = "Escenarios de congestión y condición crítica.";
            criterioAceptacion = "No ejecuta automáticamente desvíos ni medidas de control vial.";
            evidenciaPrevista = "Registro de acciones del sistema";
            estado = "Planificado";
            asuntosPendientes = "OPEN-11";
        }
        objective {
            verify 'ET-REQ-029';
        }
    }

    verification <'VC-030'> vcEtReq030 : VerificacionRequisitoW1 {
        doc /* Entrega datos según contrato (TBD) sin afectar la primera fase. */
        subject soi :> ecoTrafico;
        @VerificationMethod {
            kind = VerificationMethodKind::inspect;
        }
        @CriterioVerificacion {
            requisito = "ET-REQ-030";
            condiciones = "Fase futura: revisión de la interfaz cuando se defina.";
            criterioAceptacion = "Entrega datos según contrato (TBD) sin afectar la primera fase.";
            evidenciaPrevista = "Informe de inspección";
            estado = "Bloqueado";
            asuntosPendientes = "OPEN-10";
        }
        objective {
            verify 'ET-REQ-030';
        }
    }

    // ------------------------------------------------------------
    // Vistas
    // ------------------------------------------------------------
    view def VistaRequisitosW1 {
        doc /* Requisitos W1 ET-REQ-001..030. */
    }
    view vistaRequisitosW1 : VistaRequisitosW1 {
        expose 'ET-REQ-001';
        expose 'ET-REQ-002';
        expose 'ET-REQ-003';
        expose 'ET-REQ-004';
        expose 'ET-REQ-005';
        expose 'ET-REQ-006';
        expose 'ET-REQ-007';
        expose 'ET-REQ-008';
        expose 'ET-REQ-009';
        expose 'ET-REQ-010';
        expose 'ET-REQ-011';
        expose 'ET-REQ-012';
        expose 'ET-REQ-013';
        expose 'ET-REQ-014';
        expose 'ET-REQ-015';
        expose 'ET-REQ-016';
        expose 'ET-REQ-017';
        expose 'ET-REQ-018';
        expose 'ET-REQ-019';
        expose 'ET-REQ-020';
        expose 'ET-REQ-021';
        expose 'ET-REQ-022';
        expose 'ET-REQ-023';
        expose 'ET-REQ-024';
        expose 'ET-REQ-025';
        expose 'ET-REQ-026';
        expose 'ET-REQ-027';
        expose 'ET-REQ-028';
        expose 'ET-REQ-029';
        expose 'ET-REQ-030';
    }

    view def VistaVerificacionW1 {
        doc /* Requisitos W1 y el caso que verifica cada uno (relaciones verify). */
    }
    view vistaVerificacionW1 : VistaVerificacionW1 {
        expose 'ET-REQ-001';
        expose 'ET-REQ-002';
        expose 'ET-REQ-003';
        expose 'ET-REQ-004';
        expose 'ET-REQ-005';
        expose 'ET-REQ-006';
        expose 'ET-REQ-007';
        expose 'ET-REQ-008';
        expose 'ET-REQ-009';
        expose 'ET-REQ-010';
        expose 'ET-REQ-011';
        expose 'ET-REQ-012';
        expose 'ET-REQ-013';
        expose 'ET-REQ-014';
        expose 'ET-REQ-015';
        expose 'ET-REQ-016';
        expose 'ET-REQ-017';
        expose 'ET-REQ-018';
        expose 'ET-REQ-019';
        expose 'ET-REQ-020';
        expose 'ET-REQ-021';
        expose 'ET-REQ-022';
        expose 'ET-REQ-023';
        expose 'ET-REQ-024';
        expose 'ET-REQ-025';
        expose 'ET-REQ-026';
        expose 'ET-REQ-027';
        expose 'ET-REQ-028';
        expose 'ET-REQ-029';
        expose 'ET-REQ-030';
        expose 'VC-001';
        expose 'VC-002';
        expose 'VC-003';
        expose 'VC-004';
        expose 'VC-005';
        expose 'VC-006';
        expose 'VC-007';
        expose 'VC-008';
        expose 'VC-009';
        expose 'VC-010';
        expose 'VC-011';
        expose 'VC-012';
        expose 'VC-013';
        expose 'VC-014';
        expose 'VC-015';
        expose 'VC-016';
        expose 'VC-017';
        expose 'VC-018';
        expose 'VC-019';
        expose 'VC-020';
        expose 'VC-021';
        expose 'VC-022';
        expose 'VC-023';
        expose 'VC-024';
        expose 'VC-025';
        expose 'VC-026';
        expose 'VC-027';
        expose 'VC-028';
        expose 'VC-029';
        expose 'VC-030';
    }

}
