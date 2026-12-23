package EcoTrafico_CajaNegra {

    private import ScalarValues::*;
    private import Views::*;

    // ============================================================
    // MODELO DE REFERENCIA – MAGICGRID, PROBLEMA / CAJA NEGRA
    // Celdas cubiertas: B1 necesidades, B2 casos de uso,
    // B3 contexto y B4 medidas de efectividad.
    //
    // Regla de frontera: EcoTráfico-IoT se modela como una única
    // unidad. Solo se declaran puertos e intercambios de frontera.
    // No se introducen sensores, controladores, gateways, brokers,
    // bases de datos, backends ni algoritmos internos.
    // ============================================================

    // ------------------------------------------------------------
    // Metadatos de trazabilidad (B1–B4)
    // Atributos opcionales [0..1] para evitar advertencia SSM050
    // ------------------------------------------------------------
    metadata def Traza {
        attribute id : String [0..1];
        attribute needs : String [0..1];
        attribute useCases : String [0..1];
        attribute flows : String [0..1];
        attribute moes : String [0..1];
        attribute stakeholders : String [0..1];
        attribute phase : String [0..1];
        attribute note : String [0..1];
    }

    // ------------------------------------------------------------
    // B3 – Tipos de intercambio en la frontera
    // ------------------------------------------------------------
    item def ObservacionAmbientalVial {
        attribute temperatura_C : Real;
        attribute humedadRelativa_pct : Real;
        attribute ica : Real;
        attribute materialParticulado : Real;
        attribute co2_ppm : Real;
        attribute flujoVehicular_veh_min : Real;
        attribute marcaTemporal : String;
        attribute referenciaEspacial : String;
        doc /* Fenómeno observado del entorno; no es un componente del SoI. */
    }

    item def SolicitudConsulta {
        attribute zona : String;
        attribute periodo : String;
        attribute variables : String;
        doc /* Solicitud externa de consulta. */
    }

    item def AlertaContextualizada {
        attribute variable : String;
        attribute valor : Real;
        attribute unidad : String;
        attribute umbral : Real;
        attribute marcaTemporal : String;
        attribute ubicacion : String;
        attribute estadoCalidad : String;
        doc /* Alerta emitida hacia el exterior con contexto suficiente. */
    }

    item def InformacionIntegradaHistorica {
        attribute zona : String;
        attribute periodo : String;
        attribute variables : String;
        attribute estadoCalidad : String;
        attribute referenciaTemporal : String;
        doc /* Información integrada o histórica entregada al exterior. */
    }

    item def SolicitudInformacionPublica {
        attribute zonaOCorredor : String;
        doc /* Solicitud ciudadana sujeta a política de publicación. */
    }

    item def InformacionPublicaAutorizada {
        attribute zonaOCorredor : String;
        attribute marcaTemporal : String;
        attribute antiguedad : String;
        attribute estadoPublicacion : String;
        doc /* Información agregada y autorizada para el público. */
    }

    item def ConsultaEstadoTecnico {
        attribute alcance : String;
        doc /* Consulta de estado, incidencias o diagnóstico autorizado. */
    }

    item def EstadoConectividad {
        attribute disponibilidadEnlace : String;
        attribute confirmacionEntrega : String;
        doc /* Disponibilidad y confirmaciones de la infraestructura externa. */
    }

    item def EstadoCalidadInformacion {
        attribute disponibilidad : String;
        attribute completitud : String;
        attribute oportunidad : String;
        attribute validez : String;
        doc /* Estado de calidad y disponibilidad de los registros. */
    }

    item def DatosPreparadosParaAnalitica {
        attribute zona : String;
        attribute periodo : String;
        attribute variables : String;
        attribute estadoCalidad : String;
        attribute procedencia : String;
        doc /* Conjunto histórico preparado para el servicio externo futuro. */
    }

    item def PrediccionYRecomendacion {
        attribute horizonte_min : Real;
        attribute variableObjetivo : String;
        attribute incertidumbre : String;
        doc /* Salida futura del servicio externo de analítica; no es del SoI. */
    }

    // Puertos tipados con ítems direccionales (in / out) y conjugación (~)
    port def PuertoObservacion {
        out item observacion : ObservacionAmbientalVial;
    }
    port def PuertoSolicitudConsulta {
        out item solicitud : SolicitudConsulta;
    }
    port def PuertoAlerta {
        out item alerta : AlertaContextualizada;
    }
    port def PuertoInformacionIntegrada {
        out item infoIntegrada : InformacionIntegradaHistorica;
    }
    port def PuertoSolicitudPublica {
        out item solicitudPublica : SolicitudInformacionPublica;
    }
    port def PuertoInformacionPublica {
        out item infoPublica : InformacionPublicaAutorizada;
    }
    port def PuertoEstadoTecnico {
        out item consultaEstado : ConsultaEstadoTecnico;
    }
    port def PuertoConectividad {
        out item estadoConectividad : EstadoConectividad;
    }
    port def PuertoEstadoCalidad {
        out item estadoCalidad : EstadoCalidadInformacion;
    }
    port def PuertoDatosPreparados {
        out item datosPreparados : DatosPreparadosParaAnalitica;
    }
    port def PuertoPrediccion {
        out item prediccion : PrediccionYRecomendacion;
    }

    // ------------------------------------------------------------
    // B3 – Sistema de Interés: caja negra con interfaz externa
    // ------------------------------------------------------------
    part def PlataformaEcoTrafico {
        port observacionesAmbientales : ~PuertoObservacion;
        port solicitudesConsulta : ~PuertoSolicitudConsulta;
        port alertas : PuertoAlerta;
        port informacionIntegrada : PuertoInformacionIntegrada;
        port solicitudesPublicas : ~PuertoSolicitudPublica;
        port informacionPublica : PuertoInformacionPublica;
        port estadoTecnico : ~PuertoEstadoTecnico;
        port conectividad : ~PuertoConectividad;
        port estadoCalidad : PuertoEstadoCalidad;
        port datosPreparados : PuertoDatosPreparados;
    }
    part ecoTrafico : PlataformaEcoTrafico;

    // ------------------------------------------------------------
    // B3 – Actores humanos y organizaciones externas
    // ------------------------------------------------------------
    part def GerenciaMovilidadAmbiente;

    part def OperadorCentroControl {
        port solicitudesConsulta : PuertoSolicitudConsulta;
        port alertasRecibidas : ~PuertoAlerta;
        port informacionIntegrada : ~PuertoInformacionIntegrada;
        port predicciones : ~PuertoPrediccion;
    }

    part def AnalistaMovilidadAmbiente {
        port solicitudesConsulta : PuertoSolicitudConsulta;
        port informacionIntegrada : ~PuertoInformacionIntegrada;
        port predicciones : ~PuertoPrediccion;
    }

    part def CiudadanoConductor {
        port solicitudesPublicas : PuertoSolicitudPublica;
        port informacionPublica : ~PuertoInformacionPublica;
    }

    part def PersonalOperacionMantenimiento {
        port consultasEstado : PuertoEstadoTecnico;
    }

    part def AdministradorPlataforma {
        port estadoCalidad : ~PuertoEstadoCalidad;
    }

    part def AutoridadTransitoGestion {
        port predicciones : ~PuertoPrediccion;
    }

    part def ResponsableDatosPrivacidad;

    // ------------------------------------------------------------
    // B3 – Entidades externas y entorno
    // ------------------------------------------------------------
    part def InfraestructuraConectividad {
        port estadoEnlace : PuertoConectividad;
    }

    part def EntornoAtmosfericoVial {
        port observaciones : PuertoObservacion;
    }

    part def ServicioAnaliticaFutura {
        port datosPreparados : ~PuertoDatosPreparados;
        port predicciones : PuertoPrediccion;
    }

    // ------------------------------------------------------------
    // B3 – Contexto completo: SoI + externos + flujos FL-01..FL-11
    // ------------------------------------------------------------
    part def ContextoEcoTrafico {
        part soi : PlataformaEcoTrafico;
        part gerencia : GerenciaMovilidadAmbiente;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part tecnico : PersonalOperacionMantenimiento;
        part administrador : AdministradorPlataforma;
        part autoridad : AutoridadTransitoGestion;
        part responsableDatos : ResponsableDatosPrivacidad;
        part entorno : EntornoAtmosfericoVial;
        part conectividad : InfraestructuraConectividad;
        part analiticaFutura : ServicioAnaliticaFutura;

        flow of ObservacionAmbientalVial from entorno.observaciones.observacion to soi.observacionesAmbientales.observacion {
            @Traza {
                id = "FL-01";
                needs = "NEED-01; NEED-02; NEED-10";
                useCases = "UC-01; UC-02; UC-08";
                phase = "Primera fase";
                note = "Observaciones ambientales y de flujo vehicular hacia el SoI.";
            }
        }

        flow of AlertaContextualizada from soi.alertas.alerta to operador.alertasRecibidas.alerta {
            @Traza {
                id = "FL-02";
                needs = "NEED-02; NEED-10";
                useCases = "UC-02; UC-08";
                phase = "Primera fase";
                note = "Alerta contextualizada hacia el operador; notificación remota pendiente.";
            }
        }

        flow of InformacionIntegradaHistorica from soi.informacionIntegrada.infoIntegrada to analista.informacionIntegrada.infoIntegrada {
            @Traza {
                id = "FL-03";
                needs = "NEED-01; NEED-03; NEED-06; NEED-09; NEED-10";
                useCases = "UC-01; UC-03; UC-06; UC-08";
                phase = "Primera fase";
                note = "Información integrada e histórica con metadatos de calidad.";
            }
        }

        flow of SolicitudConsulta from operador.solicitudesConsulta.solicitud to soi.solicitudesConsulta.solicitud {
            @Traza {
                id = "FL-04";
                needs = "NEED-01; NEED-03";
                useCases = "UC-01; UC-03";
                phase = "Primera fase";
                note = "Solicitudes de consulta del operador y del analista.";
            }
        }
        flow of SolicitudConsulta from analista.solicitudesConsulta.solicitud to soi.solicitudesConsulta.solicitud;

        flow of SolicitudInformacionPublica from ciudadano.solicitudesPublicas.solicitudPublica to soi.solicitudesPublicas.solicitudPublica {
            @Traza {
                id = "FL-05";
                needs = "NEED-04; NEED-11";
                useCases = "UC-04";
                phase = "Primera fase condicionada";
                note = "Solicitud ciudadana sujeta a política de publicación.";
            }
        }

        flow of InformacionPublicaAutorizada from soi.informacionPublica.infoPublica to ciudadano.informacionPublica.infoPublica {
            @Traza {
                id = "FL-06";
                needs = "NEED-04; NEED-11";
                useCases = "UC-04";
                phase = "Primera fase condicionada";
                note = "Información pública agregada y autorizada.";
            }
        }

        flow of ConsultaEstadoTecnico from tecnico.consultasEstado.consultaEstado to soi.estadoTecnico.consultaEstado {
            @Traza {
                id = "FL-07";
                needs = "NEED-05; NEED-07; NEED-08";
                useCases = "UC-05";
                phase = "Primera fase";
                note = "Consultas de estado, incidencias y diagnóstico autorizado.";
            }
        }

        flow of EstadoConectividad from conectividad.estadoEnlace.estadoConectividad to soi.conectividad.estadoConectividad {
            @Traza {
                id = "FL-08";
                needs = "NEED-02; NEED-05; NEED-08";
                useCases = "UC-02; UC-05";
                phase = "Primera fase";
                note = "Disponibilidad del enlace y confirmaciones de sincronización.";
            }
        }

        flow of EstadoCalidadInformacion from soi.estadoCalidad.estadoCalidad to administrador.estadoCalidad.estadoCalidad {
            @Traza {
                id = "FL-09";
                needs = "NEED-06; NEED-11";
                useCases = "UC-06";
                phase = "Primera fase";
                note = "Estado de calidad, integridad y registros incompletos o atrasados.";
            }
        }

        flow of DatosPreparadosParaAnalitica from soi.datosPreparados.datosPreparados to analiticaFutura.datosPreparados.datosPreparados {
            @Traza {
                id = "FL-10";
                needs = "NEED-09";
                useCases = "UC-07";
                phase = "Futura";
                note = "Datos históricos preparados para el servicio externo de analítica.";
            }
        }

        flow of PrediccionYRecomendacion from analiticaFutura.predicciones.prediccion to operador.predicciones.prediccion {
            @Traza {
                id = "FL-11";
                needs = "NEED-09";
                useCases = "UC-07";
                phase = "Futura";
                note = "Predicciones y recomendaciones del servicio externo futuro.";
            }
        }
        flow of PrediccionYRecomendacion from analiticaFutura.predicciones.prediccion to analista.predicciones.prediccion;
        flow of PrediccionYRecomendacion from analiticaFutura.predicciones.prediccion to autoridad.predicciones.prediccion;
    }
    part contexto : ContextoEcoTrafico;

    // ------------------------------------------------------------
    // B1 – Interesados y necesidades
    // ------------------------------------------------------------
    requirement def Necesidad {
        subject soi : PlataformaEcoTrafico;
        doc /* Necesidad de un interesado sobre el SoI. */
    }

    requirement NEED01_InformacionIntegrada : Necesidad {
        @Traza {
            id = "NEED-01";
            stakeholders = "STK-01; STK-02";
            phase = "Primera fase";
            note = "No fija tecnología ni arquitectura.";
        }
        doc /* Disponer de información ambiental y vehicular integrada por zona y periodo. */
    }

    requirement NEED02_AvisosOportunos : Necesidad {
        @Traza {
            id = "NEED-02";
            stakeholders = "STK-02";
            phase = "Primera fase";
            note = "El plazo de notificación remota no está definido.";
        }
        doc /* Recibir avisos oportunos y contextualizados ante condiciones que requieren atención. */
    }

    requirement NEED03_HistoricosTrazables : Necesidad {
        @Traza {
            id = "NEED-03";
            stakeholders = "STK-03";
            phase = "Primera fase";
            note = "Reglas de calidad histórica por precisar.";
        }
        doc /* Consultar históricos consistentes y trazables para analizar tendencias y comparar periodos y zonas. */
    }

    requirement NEED04_InformacionPublica : Necesidad {
        @Traza {
            id = "NEED-04";
            stakeholders = "STK-04";
            phase = "Primera fase condicionada";
            note = "Política de publicación pendiente.";
        }
        doc /* Acceder a información comprensible y pertinente sobre condiciones del entorno vial. */
    }

    requirement NEED05_EstadoContinuidad : Necesidad {
        @Traza {
            id = "NEED-05";
            stakeholders = "STK-05";
            phase = "Primera fase";
            note = "Validar alcance del estado técnico visible.";
        }
        doc /* Conocer el estado de continuidad de datos y las incidencias que requieren intervención. */
    }

    requirement NEED06_CalidadInformacion : Necesidad {
        @Traza {
            id = "NEED-06";
            stakeholders = "STK-06";
            phase = "Primera fase";
            note = "Reglas de calidad deben acordarse.";
        }
        doc /* Distinguir información válida, incompleta, atrasada o no disponible para evitar interpretaciones erróneas. */
    }

    requirement NEED07_AutonomiaConsumo : Necesidad {
        @Traza {
            id = "NEED-07";
            stakeholders = "STK-01; STK-07";
            phase = "Primera fase";
            note = "Restricción de autonomía y consumo; perfil de potencia por validar.";
        }
        doc /* Mantener la operación dentro de las restricciones de autonomía y consumo previstas. */
    }

    requirement NEED08_ConservacionSincronizacion : Necesidad {
        @Traza {
            id = "NEED-08";
            stakeholders = "STK-05; STK-08";
            phase = "Primera fase";
            note = "Unidad de lectura y política de desbordamiento pendientes.";
        }
        doc /* Conservar temporalmente las lecturas durante pérdida de internet y sincronizarlas al recuperar conectividad. */
    }

    requirement NEED09_DatosParaAnalitica : Necesidad {
        @Traza {
            id = "NEED-09";
            stakeholders = "STK-09";
            phase = "Futura";
            note = "No compromete predicción en la primera fase.";
        }
        doc /* Disponer de datos históricos estructurados, consistentes y sincronizados para una futura analítica predictiva. */
    }

    requirement NEED10_CriticidadCongestion : Necesidad {
        @Traza {
            id = "NEED-10";
            stakeholders = "STK-01; STK-10";
            phase = "Primera fase";
            note = "Definición operacional de mala calidad del aire pendiente.";
        }
        doc /* Distinguir congestión alta y condición crítica combinada para apoyar la evaluación de gestión. */
    }

    requirement NEED11_AccesoPrivacidad : Necesidad {
        @Traza {
            id = "NEED-11";
            stakeholders = "STK-06; STK-11";
            phase = "Primera fase";
            note = "Debe aprobarse política de datos y perfiles.";
        }
        doc /* Asegurar que la información publicada sea apropiada para cada perfil y que los datos restringidos estén protegidos. */
    }

    // ------------------------------------------------------------
    // B2 – Casos de uso: objetivos observables desde el exterior
    // ------------------------------------------------------------
    use case def UC01_ConsultarCondicionesIntegradas {
        @Traza {
            id = "UC-01";
            needs = "NEED-01; NEED-03";
            flows = "FL-01; FL-03; FL-04";
            moes = "MOE-02; MOE-04; MOE-05";
            phase = "Primera fase";
            note = "Trazabilidad canónica: consulta integrada con continuidad histórica.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* Consultar variables ambientales y flujo vehicular integrados por zona y periodo. */
        }
        satisfy NEED01_InformacionIntegrada;
        satisfy NEED03_HistoricosTrazables;
    }

    use case def UC02_RecibirGestionarAlertaUmbral {
        @Traza {
            id = "UC-02";
            needs = "NEED-02";
            flows = "FL-01; FL-02; FL-08";
            moes = "MOE-01";
            phase = "Primera fase";
            note = "FL-08 se incluye por la alternativa A2 de pérdida de conectividad.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Recibir alerta local contextualizada ante CO2 >1000 ppm, temperatura >38 °C o ICA >150. */
        }
        satisfy NEED02_AvisosOportunos;
    }

    use case def UC03_ConsultarHistoricosTendencias {
        @Traza {
            id = "UC-03";
            needs = "NEED-01; NEED-03";
            flows = "FL-03; FL-04";
            moes = "MOE-04; MOE-05";
            phase = "Primera fase";
            note = "La preparación específica para analítica predictiva pertenece a la evolución futura UC-07.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* Consultar y comparar registros históricos por zona, variable y periodo. */
        }
        satisfy NEED01_InformacionIntegrada;
        satisfy NEED03_HistoricosTrazables;
    }

    use case def UC04_ConsultarInformacionPublica {
        @Traza {
            id = "UC-04";
            needs = "NEED-04; NEED-11";
            flows = "FL-05; FL-06";
            moes = "MOE-05";
            phase = "Primera fase condicionada";
            note = "La política de publicación y el canal deben aprobarse.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Consultar información pública autorizada sobre condiciones ambientales y de tránsito. */
        }
        satisfy NEED04_InformacionPublica;
        satisfy NEED11_AccesoPrivacidad;
    }

    use case def UC05_GestionarContinuidadSincronizacion {
        @Traza {
            id = "UC-05";
            needs = "NEED-05; NEED-07; NEED-08";
            flows = "FL-07; FL-08";
            moes = "MOE-03";
            phase = "Primera fase";
            note = "NEED-07 es restricción de autonomía/consumo; se vincula por continuidad operativa.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor tecnico : PersonalOperacionMantenimiento;
        objective {
            doc /* Verificar conservación temporal y sincronización tras pérdida y recuperación de conectividad. */
        }
        satisfy NEED05_EstadoContinuidad;
        satisfy NEED07_AutonomiaConsumo;
        satisfy NEED08_ConservacionSincronizacion;
    }

    use case def UC06_RevisarCalidadEstadoInformacion {
        @Traza {
            id = "UC-06";
            needs = "NEED-06; NEED-11";
            flows = "FL-03; FL-09";
            moes = "MOE-04";
            phase = "Primera fase";
            note = "La revisión de calidad de primera fase no compromete las reglas de preparación para IA futura.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor administrador : AdministradorPlataforma;
        objective {
            doc /* Revisar registros incompletos, inválidos, atrasados o no disponibles. */
        }
        satisfy NEED06_CalidadInformacion;
        satisfy NEED11_AccesoPrivacidad;
    }

    use case def UC07_ObtenerDatosPreparadosParaPrediccion {
        @Traza {
            id = "UC-07";
            needs = "NEED-09";
            flows = "FL-10; FL-11";
            moes = "MOE-06";
            phase = "Futura";
            note = "El servicio de IA permanece externo; no condiciona la primera fase.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor servicioIA : ServicioAnaliticaFutura;
        objective {
            doc /* Entregar datos históricos estructurados, consistentes y sincronizados para predicción futura. */
        }
        satisfy NEED09_DatosParaAnalitica;
    }

    use case def UC08_RevisarCondicionCongestionCritica {
        @Traza {
            id = "UC-08";
            needs = "NEED-01; NEED-02; NEED-10";
            flows = "FL-01; FL-02; FL-03";
            moes = "MOE-05; MOE-07";
            phase = "Primera fase";
            note = "El umbral de mala calidad del aire y la ventana de coincidencia están pendientes.";
        }
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        actor autoridad : AutoridadTransitoGestion;
        objective {
            doc /* Revisar eventos de congestión >25 veh/min coincidentes con mala calidad del aire, cuyo umbral debe validarse. */
        }
        satisfy NEED01_InformacionIntegrada;
        satisfy NEED02_AvisosOportunos;
        satisfy NEED10_CriticidadCongestion;
    }

    // ------------------------------------------------------------
    // B4 – Medidas de efectividad y criterios operacionales
    // ------------------------------------------------------------
    requirement def MOE01_OportunidadAlertaLocal {
        subject soi : PlataformaEcoTrafico;
        attribute tiempoAlertaLocal_ms : Real;
        require constraint { tiempoAlertaLocal_ms < 500.0 }
        doc /* Tiempo entre reconocimiento de la condición y activación local. Unidad: ms. */
    }
    requirement MOE01 : MOE01_OportunidadAlertaLocal {
        @Traza {
            id = "MOE-01";
            needs = "NEED-02";
            useCases = "UC-02; UC-08";
            phase = "Primera fase";
            note = "Aplica a la alerta local; no define el tiempo de notificación remota.";
        }
    }

    requirement def MOE02_ActualizacionOportuna {
        subject soi : PlataformaEcoTrafico;
        attribute intervaloActualizacion_s : Real;
        doc /* Intervalo entre registros válidos consecutivos. Criterio del caso: cada 5 s; tolerancia por validar. */
    }
    requirement MOE02 : MOE02_ActualizacionOportuna {
        @Traza {
            id = "MOE-02";
            needs = "NEED-01";
            useCases = "UC-01; UC-08";
            phase = "Primera fase";
            note = "Medida de desempeño que contribuye a la efectividad; no es un MoE de impacto.";
        }
    }

    requirement def MOE03_ContinuidadDatos {
        subject soi : PlataformaEcoTrafico;
        attribute lecturasRetenidas : Integer;
        attribute proporcionSincronizada_pct : Real;
        require constraint { lecturasRetenidas >= 50 }
        doc /* Conservación durante la interrupción y proporción sincronizada al restablecerse el enlace. */
    }
    requirement MOE03 : MOE03_ContinuidadDatos {
        @Traza {
            id = "MOE-03";
            needs = "NEED-05; NEED-08";
            useCases = "UC-05";
            phase = "Primera fase";
            note = "Unidad exacta de lectura pendiente: variable, registro multivariable o paquete.";
        }
    }

    requirement def MOE04_CoberturaInformacionValida {
        subject soi : PlataformaEcoTrafico;
        attribute coberturaInformacionValida_pct : Real;
        doc /* Registros válidos disponibles respecto del total esperado. Línea base y meta por medir. */
    }
    requirement MOE04 : MOE04_CoberturaInformacionValida {
        @Traza {
            id = "MOE-04";
            needs = "NEED-01; NEED-03; NEED-06";
            useCases = "UC-01; UC-03; UC-06";
            phase = "Primera fase";
            note = "Requiere definir piloto y reglas de validez.";
        }
    }

    requirement def MOE05_UtilidadGestion {
        subject soi : PlataformaEcoTrafico;
        attribute utilidadGestion_pct : Real;
        doc /* Proporción de tareas de identificación o revisión completadas correctamente; complementable con evaluación de usuarios. */
    }
    requirement MOE05 : MOE05_UtilidadGestion {
        @Traza {
            id = "MOE-05";
            needs = "NEED-01; NEED-03; NEED-04; NEED-10; NEED-11";
            useCases = "UC-01; UC-03; UC-04; UC-08";
            phase = "Primera fase";
            note = "Método, muestra y meta por validar.";
        }
    }

    requirement def MOE06_PreparacionDatosAnalitica {
        subject soi : PlataformaEcoTrafico;
        attribute preparacionDatos_pct : Real;
        doc /* Proporción de registros que cumplen completitud, consistencia temporal, validez y trazabilidad. */
    }
    requirement MOE06 : MOE06_PreparacionDatosAnalitica {
        @Traza {
            id = "MOE-06";
            needs = "NEED-09";
            useCases = "UC-07";
            phase = "Futura";
            note = "Se aplica a la preparación de datos para la futura analítica; no es criterio comprometido de UC-03 ni UC-06 en primera fase.";
        }
    }

    requirement def MOE07_ReconocimientoCriticidadCombinada {
        subject soi : PlataformaEcoTrafico;
        attribute eventosCriticosCorrectos_pct : Real;
        attribute umbralCongestion_veh_min : Real = 25.0;
        doc /* Proporción de eventos de congestión alta coincidentes con mala calidad del aire clasificados correctamente. Umbral ambiental pendiente. */
    }
    requirement MOE07 : MOE07_ReconocimientoCriticidadCombinada {
        @Traza {
            id = "MOE-07";
            needs = "NEED-02; NEED-10";
            useCases = "UC-08";
            phase = "Primera fase";
            note = "No establecer el umbral de mala calidad del aire sin validación.";
        }
    }

    // ------------------------------------------------------------
    // Vistas transversales (B2–B3)
    // ------------------------------------------------------------
    view def VistaContextoInteresados {
        doc /* Contexto de caja negra: SoI, interesados, actores, entorno y flujos FL-01..FL-11. */
    }
    view vistaContextoInteresados : VistaContextoInteresados {
        expose contexto::**;
        render asInterconnectionDiagram;
    }

    view def VistaCasosUsoActores {
        doc /* Casos de uso B2 con sus actores primarios y secundarios; UC-07 es futuro. */
    }
    view vistaCasosUsoActores : VistaCasosUsoActores {
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_RecibirGestionarAlertaUmbral;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
        expose UC07_ObtenerDatosPreparadosParaPrediccion;
        expose UC08_RevisarCondicionCongestionCritica;
        render asTreeDiagram;
    }

    // ------------------------------------------------------------
    // Relaciones conceptuales entre casos de uso (no include/extend)
    // ------------------------------------------------------------
    // UC-01 ~ UC-03: continuidad de consulta; no hay include obligatorio.
    // UC-02 ~ UC-08: eventos relacionados, con reglas distintas.
    // UC-05 condiciona la disponibilidad de UC-01, UC-03 y UC-06.
    // UC-06 aporta metadatos de calidad a UC-01, UC-03, UC-04 y UC-07.
    // UC-07 es futuro y no condiciona la primera fase.
    // Las asociaciones actor–caso se catalogan en data/06_relaciones_actor_caso_uso.csv.
        // ------------------------------------------------------------
    // Vista Tabular / Matriz de Trazabilidad (Grid View)
    // ------------------------------------------------------------
    view def MatrizTrazabilidad {
        doc /* Matriz de satisfacción entre Casos de Uso (B2) y Necesidades (B1). */
    }

    view matrizCasosUsoNecesidades : MatrizTrazabilidad {
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_RecibirGestionarAlertaUmbral;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
        expose UC07_ObtenerDatosPreparadosParaPrediccion;
        expose UC08_RevisarCondicionCongestionCritica;
        expose NEED01_InformacionIntegrada;
        expose NEED02_AvisosOportunos;
        expose NEED03_HistoricosTrazables;
        expose NEED04_InformacionPublica;
        expose NEED05_EstadoContinuidad;
        expose NEED06_CalidadInformacion;
        expose NEED07_AutonomiaConsumo;
        expose NEED08_ConservacionSincronizacion;
        expose NEED09_DatosParaAnalitica;
        expose NEED10_CriticidadCongestion;
        expose NEED11_AccesoPrivacidad;
    }




}
