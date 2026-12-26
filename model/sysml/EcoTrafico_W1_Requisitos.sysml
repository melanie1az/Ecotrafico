package EcoTrafico_W1 {

    doc /* Laboratorio 04. W1 – Requisitos del sistema EcoTráfico-IoT.
     * Usa el modelo de Caja Negra (B1–B4) sin modificarlo.
     * Los requisitos son candidatos hasta que los interesados los validen. */

    private import AliotViews::*;
    private import EcoTrafico_CajaNegra::*;
    private import ScalarValues::*;
    private import VerificationCases::*;
    private import Views::*;

    // ------------------------------------------------------------
    // Tipos y atributos comunes (iguales a los del catálogo CSV)
    // ------------------------------------------------------------
    package Definiciones {
        enum def TipoRequisito {
            enum funcional;
            enum rendimiento;
            enum calidad;
            enum interfaz;
            enum restriccion;
        }

        enum def Prioridad {
            enum alta;
            enum media;
            enum baja;
        }

        enum def EstadoRequisito {
            enum candidato;
            enum enAnalisis;
            enum pendienteValidacion;
            enum validado;
            enum rechazado;
        }

        requirement def RequisitoSistema {
            subject soi : PlataformaEcoTrafico;
            attribute tipo : TipoRequisito;
            attribute prioridad : Prioridad;
            attribute estado : EstadoRequisito;
            attribute asuntoAbierto : String;
        }
    }
    private import Definiciones::*;

    // ------------------------------------------------------------
    // Requisitos ET-REQ-001 a ET-REQ-021
    // ------------------------------------------------------------
    package Requisitos {
        requirement <'ET-REQ-001'> consultaIntegrada : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá presentar en una misma consulta los valores disponibles de temperatura ambiente, humedad relativa, calidad del aire, CO₂ y flujo vehicular de la zona y el periodo seleccionados. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "AP-03; AP-04";
        }

        requirement <'ET-REQ-002'> umbralCo2 : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de CO₂ mayor que 1000 ppm. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "OPEN-03";
            attribute umbralPpm : Real = 1000.0;
            attribute co2Ppm : Real;
            attribute medicionValida : Boolean;
            attribute alertaReconocida : Boolean;
            require constraint { alertaReconocida == (medicionValida and co2Ppm > umbralPpm) }
        }

        requirement <'ET-REQ-003'> umbralTemperatura : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de temperatura ambiente mayor que 38 °C. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "38 °C (pendiente de confirmar la fuente y la vigencia)";
            attribute umbralC : Real = 38.0;
            attribute temperaturaC : Real;
            attribute medicionValida : Boolean;
            attribute alertaReconocida : Boolean;
            require constraint { alertaReconocida == (medicionValida and temperaturaC > umbralC) }
        }

        requirement <'ET-REQ-004'> umbralIca : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de ICA mayor que 150. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-04";
            attribute limiteIca : Real = 150.0;
            attribute ica : Real;
            attribute medicionValida : Boolean;
            attribute alertaReconocida : Boolean;
            require constraint { alertaReconocida == (medicionValida and ica > limiteIca) }
        }

        requirement <'ET-REQ-005'> congestionAlta : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá clasificar como congestión alta todo flujo vehicular mayor que 25 vehículos por minuto. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "AP-06";
            attribute umbralVehMin : Real = 25.0;
            attribute flujoVehMin : Real;
            attribute congestionReconocida : Boolean;
            require constraint { congestionReconocida == (flujoVehMin > umbralVehMin) }
        }

        requirement <'ET-REQ-006'> condicionCritica : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá clasificar un evento como condición crítica cuando, y solo cuando, la congestión alta y la mala calidad del aire coincidan en la ventana temporal aprobada. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-01; AP-06";
        }

        requirement <'ET-REQ-007'> consultaHistorica : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá permitir la consulta de registros históricos por zona, variable y periodo. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "OPEN-14";
        }

        requirement <'ET-REQ-008'> conservacionLecturas : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá conservar al menos 50 lecturas durante una pérdida de conectividad. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "AP-02";
            attribute minimoLecturas : Integer = 50;
            attribute lecturasConservadas : Integer;
            require constraint { lecturasConservadas >= minimoLecturas }
        }

        requirement <'ET-REQ-009'> sincronizacionAutomatica : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá sincronizar automáticamente las lecturas conservadas cuando se restablezca la conectividad. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "AP-02";
        }

        requirement <'ET-REQ-010'> estadoCalidad : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá indicar si la información consultada es válida, inválida, incompleta, atrasada, ausente o no evaluada. */
            attribute :>> tipo = TipoRequisito::calidad;
            attribute :>> prioridad = Prioridad::media;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "OPEN-12";
        }

        requirement <'ET-REQ-011'> accesoPorPerfil : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá permitir el acceso a la información solo según el perfil autorizado del usuario. */
            attribute :>> tipo = TipoRequisito::calidad;
            attribute :>> prioridad = Prioridad::media;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-08";
        }

        requirement <'ET-REQ-012'> referenciaObservaciones : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá asociar a cada observación recibida su marca temporal y su referencia espacial. */
            attribute :>> tipo = TipoRequisito::interfaz;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "AP-03";
        }

        requirement <'ET-REQ-013'> actualizacionVariables : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá actualizar cada variable observada cada 5 segundos. */
            attribute :>> tipo = TipoRequisito::rendimiento;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "OPEN-12; sin código: tolerancia de los 5 s";
            attribute periodoS : Real = 5.0;
        }

        requirement <'ET-REQ-014'> alertaLocal : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá activar la alerta local en menos de 500 ms desde que reconoce una condición de alerta ambiental. */
            attribute :>> tipo = TipoRequisito::rendimiento;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "AP-05";
            attribute limiteMs : Real = 500.0;
            attribute tiempoActivacionMs : Real;
            require constraint { tiempoActivacionMs < limiteMs }
        }

        requirement <'ET-REQ-015'> contenidoAlerta : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá incluir en cada alerta el tipo de evento, la variable, el valor, la unidad, el umbral superado, la marca temporal y la ubicación. */
            attribute :>> tipo = TipoRequisito::interfaz;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "Ninguno";
        }

        requirement <'ET-REQ-016'> metadatosEntregados : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá acompañar cada dato entregado en una consulta con su variable, unidad, marca temporal, ubicación y estado de calidad. */
            attribute :>> tipo = TipoRequisito::interfaz;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "OPEN-12";
        }

        requirement <'ET-REQ-017'> informacionPublica : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá entregar la información pública autorizada de la zona o corredor que solicite el ciudadano. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::media;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-08";
        }

        requirement <'ET-REQ-018'> publicacionAutorizada : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá publicar únicamente información autorizada por la política de publicación vigente. */
            attribute :>> tipo = TipoRequisito::restriccion;
            attribute :>> prioridad = Prioridad::media;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-08";
        }

        requirement <'ET-REQ-019'> estadoContinuidad : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá informar al personal técnico autorizado el estado de continuidad de datos, formado por la disponibilidad del enlace y la cantidad de lecturas pendientes de sincronizar. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::candidato;
            attribute :>> asuntoAbierto = "AP-02";
        }

        requirement <'ET-REQ-020'> potenciaMaxima : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá operar con un consumo de potencia de 1.5 W como máximo. */
            attribute :>> tipo = TipoRequisito::restriccion;
            attribute :>> prioridad = Prioridad::media;
            attribute :>> estado = EstadoRequisito::pendienteValidacion;
            attribute :>> asuntoAbierto = "AP-07";
            attribute limiteW : Real = 1.5;
            attribute potenciaW : Real;
            require constraint { potenciaW <= limiteW }
        }

        requirement <'ET-REQ-021'> comunicacionEventos : RequisitoSistema {
            doc /* La Plataforma EcoTráfico-IoT deberá comunicar al operador del centro de control todo evento que reconozca como alerta ambiental o condición crítica. */
            attribute :>> tipo = TipoRequisito::funcional;
            attribute :>> prioridad = Prioridad::alta;
            attribute :>> estado = EstadoRequisito::enAnalisis;
            attribute :>> asuntoAbierto = "AP-01; AP-05";
        }
    }

    // ------------------------------------------------------------
    // Trazabilidad hacia las fuentes B1–B4
    // Los flujos FL no tienen nombre en la Caja Negra: se enlaza el
    // puerto del SoI por donde pasa cada uno (ver docs/07, sección 9).
    // ------------------------------------------------------------
    package Trazabilidad {
        // Hacia necesidades (B1)
        dependency from Requisitos::consultaIntegrada to NEED01_InformacionIntegrada;
        dependency from Requisitos::umbralCo2 to NEED02_AvisosOportunos;
        dependency from Requisitos::umbralTemperatura to NEED02_AvisosOportunos;
        dependency from Requisitos::umbralIca to NEED02_AvisosOportunos;
        dependency from Requisitos::congestionAlta to NEED10_CriticidadCongestion;
        dependency from Requisitos::condicionCritica to NEED10_CriticidadCongestion;
        dependency from Requisitos::consultaHistorica to NEED03_HistoricosTrazables, NEED01_InformacionIntegrada;
        dependency from Requisitos::conservacionLecturas to NEED08_ConservacionSincronizacion;
        dependency from Requisitos::sincronizacionAutomatica to NEED08_ConservacionSincronizacion;
        dependency from Requisitos::estadoCalidad to NEED06_CalidadInformacion;
        dependency from Requisitos::accesoPorPerfil to NEED11_AccesoPrivacidad;
        dependency from Requisitos::referenciaObservaciones to NEED01_InformacionIntegrada, NEED03_HistoricosTrazables;
        dependency from Requisitos::actualizacionVariables to NEED01_InformacionIntegrada;
        dependency from Requisitos::alertaLocal to NEED02_AvisosOportunos;
        dependency from Requisitos::contenidoAlerta to NEED02_AvisosOportunos;
        dependency from Requisitos::metadatosEntregados to NEED03_HistoricosTrazables, NEED01_InformacionIntegrada;
        dependency from Requisitos::informacionPublica to NEED04_InformacionPublica;
        dependency from Requisitos::publicacionAutorizada to NEED11_AccesoPrivacidad;
        dependency from Requisitos::estadoContinuidad to NEED05_EstadoContinuidad;
        dependency from Requisitos::potenciaMaxima to NEED07_AutonomiaConsumo;
        dependency from Requisitos::comunicacionEventos to NEED02_AvisosOportunos, NEED10_CriticidadCongestion;

        // Hacia casos de uso (B2)
        dependency from Requisitos::consultaIntegrada to UC01_ConsultarCondicionesIntegradas;
        dependency from Requisitos::umbralCo2 to UC02_RecibirGestionarAlertaUmbral;
        dependency from Requisitos::umbralTemperatura to UC02_RecibirGestionarAlertaUmbral;
        dependency from Requisitos::umbralIca to UC02_RecibirGestionarAlertaUmbral;
        dependency from Requisitos::congestionAlta to UC08_RevisarCondicionCongestionCritica;
        dependency from Requisitos::condicionCritica to UC08_RevisarCondicionCongestionCritica;
        dependency from Requisitos::consultaHistorica to UC03_ConsultarHistoricosTendencias;
        dependency from Requisitos::conservacionLecturas to UC05_GestionarContinuidadSincronizacion;
        dependency from Requisitos::sincronizacionAutomatica to UC05_GestionarContinuidadSincronizacion;
        dependency from Requisitos::estadoCalidad to UC06_RevisarCalidadEstadoInformacion;
        dependency from Requisitos::accesoPorPerfil to UC06_RevisarCalidadEstadoInformacion;
        dependency from Requisitos::referenciaObservaciones to UC01_ConsultarCondicionesIntegradas;
        dependency from Requisitos::actualizacionVariables to UC01_ConsultarCondicionesIntegradas;
        dependency from Requisitos::alertaLocal to UC02_RecibirGestionarAlertaUmbral;
        dependency from Requisitos::contenidoAlerta to UC02_RecibirGestionarAlertaUmbral, UC08_RevisarCondicionCongestionCritica;
        dependency from Requisitos::metadatosEntregados to UC01_ConsultarCondicionesIntegradas, UC03_ConsultarHistoricosTendencias;
        dependency from Requisitos::informacionPublica to UC04_ConsultarInformacionPublica;
        dependency from Requisitos::publicacionAutorizada to UC04_ConsultarInformacionPublica;
        dependency from Requisitos::estadoContinuidad to UC05_GestionarContinuidadSincronizacion;
        dependency from Requisitos::potenciaMaxima to UC05_GestionarContinuidadSincronizacion;
        dependency from Requisitos::comunicacionEventos to UC02_RecibirGestionarAlertaUmbral, UC08_RevisarCondicionCongestionCritica;

        // Hacia los puertos de los flujos (B3)
        dependency from Requisitos::consultaIntegrada to PlataformaEcoTrafico::informacionIntegrada, PlataformaEcoTrafico::solicitudesConsulta;
        dependency from Requisitos::umbralCo2 to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::umbralTemperatura to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::umbralIca to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::congestionAlta to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::condicionCritica to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::consultaHistorica to PlataformaEcoTrafico::informacionIntegrada, PlataformaEcoTrafico::solicitudesConsulta;
        dependency from Requisitos::conservacionLecturas to PlataformaEcoTrafico::conectividad;
        dependency from Requisitos::sincronizacionAutomatica to PlataformaEcoTrafico::conectividad;
        dependency from Requisitos::estadoCalidad to PlataformaEcoTrafico::informacionIntegrada, PlataformaEcoTrafico::estadoCalidad;
        dependency from Requisitos::accesoPorPerfil to PlataformaEcoTrafico::estadoCalidad;
        dependency from Requisitos::referenciaObservaciones to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::actualizacionVariables to PlataformaEcoTrafico::observacionesAmbientales;
        dependency from Requisitos::alertaLocal to PlataformaEcoTrafico::alertas;
        dependency from Requisitos::contenidoAlerta to PlataformaEcoTrafico::alertas;
        dependency from Requisitos::metadatosEntregados to PlataformaEcoTrafico::informacionIntegrada;
        dependency from Requisitos::informacionPublica to PlataformaEcoTrafico::solicitudesPublicas, PlataformaEcoTrafico::informacionPublica;
        dependency from Requisitos::publicacionAutorizada to PlataformaEcoTrafico::informacionPublica;
        dependency from Requisitos::estadoContinuidad to PlataformaEcoTrafico::estadoTecnico, PlataformaEcoTrafico::conectividad;
        dependency from Requisitos::comunicacionEventos to PlataformaEcoTrafico::alertas;

        // Hacia medidas de efectividad (B4)
        dependency from Requisitos::consultaIntegrada to MOE04, MOE05;
        dependency from Requisitos::congestionAlta to MOE07;
        dependency from Requisitos::condicionCritica to MOE07;
        dependency from Requisitos::consultaHistorica to MOE04, MOE05;
        dependency from Requisitos::conservacionLecturas to MOE03;
        dependency from Requisitos::sincronizacionAutomatica to MOE03;
        dependency from Requisitos::estadoCalidad to MOE04;
        dependency from Requisitos::referenciaObservaciones to MOE02, MOE04;
        dependency from Requisitos::actualizacionVariables to MOE02;
        dependency from Requisitos::alertaLocal to MOE01;
        dependency from Requisitos::contenidoAlerta to MOE05;
        dependency from Requisitos::metadatosEntregados to MOE05;
        dependency from Requisitos::informacionPublica to MOE05;
        dependency from Requisitos::estadoContinuidad to MOE03;
        dependency from Requisitos::comunicacionEventos to MOE05;
    }

    // ------------------------------------------------------------
    // Casos de verificación: solo requisitos con criterio definido.
    // Condiciones y criterios en data/11_matriz_verificacion_W1.csv.
    // ------------------------------------------------------------
    package Verificacion {
        verification <'VC-001'> verificarConsultaIntegrada {
            doc /* Una sola consulta muestra los valores disponibles de las cinco variables para la zona y el periodo elegidos, e indica cuáles faltan. */
            @VerificationMethod {
                kind = VerificationMethodKind::demo;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::consultaIntegrada;
            }
        }

        verification <'VC-002'> verificarUmbralCo2 {
            doc /* Con 1000 ppm no se reconoce la condición; con 1001 ppm sí; la medición no válida no genera reconocimiento. */
            @VerificationMethod {
                kind = VerificationMethodKind::test;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::umbralCo2;
            }
        }

        verification <'VC-003'> verificarUmbralTemperatura {
            doc /* Con 38 °C no se reconoce la condición; con 38.1 °C sí; la medición no válida no genera reconocimiento. */
            @VerificationMethod {
                kind = VerificationMethodKind::test;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::umbralTemperatura;
            }
        }

        verification <'VC-005'> verificarCongestionAlta {
            doc /* Con 25 veh/min no se clasifica como congestión alta; con 26 veh/min sí. */
            @VerificationMethod {
                kind = VerificationMethodKind::test;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::congestionAlta;
            }
        }

        verification <'VC-007'> verificarConsultaHistorica {
            doc /* El resultado contiene todos los registros de la zona, la variable y el periodo elegidos, y ninguno más. */
            @VerificationMethod {
                kind = VerificationMethodKind::demo;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::consultaHistorica;
            }
        }

        verification <'VC-009'> verificarSincronizacionAutomatica {
            doc /* Todas las lecturas conservadas quedan sincronizadas sin intervención de una persona. */
            @VerificationMethod {
                kind = VerificationMethodKind::test;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::sincronizacionAutomatica;
            }
        }

        verification <'VC-012'> verificarReferenciaObservaciones {
            doc /* Todos los registros de la muestra tienen marca temporal y referencia espacial. */
            @VerificationMethod {
                kind = VerificationMethodKind::inspect;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::referenciaObservaciones;
            }
        }

        verification <'VC-014'> verificarAlertaLocal {
            doc /* En cada evento válido, el tiempo entre reconocimiento y activación local es menor que 500 ms. */
            @VerificationMethod {
                kind = VerificationMethodKind::test;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::alertaLocal;
            }
        }

        verification <'VC-015'> verificarContenidoAlerta {
            doc /* Cada alerta revisada contiene los siete datos. */
            @VerificationMethod {
                kind = VerificationMethodKind::inspect;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::contenidoAlerta;
            }
        }

        verification <'VC-016'> verificarMetadatosEntregados {
            doc /* Cada dato de los dos resultados tiene los cinco metadatos; si la calidad no se evaluó, aparece «no evaluado». */
            @VerificationMethod {
                kind = VerificationMethodKind::inspect;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::metadatosEntregados;
            }
        }

        verification <'VC-019'> verificarEstadoContinuidad {
            doc /* El estado informado coincide con el del enlace y con la cantidad de lecturas pendientes en los tres momentos. */
            @VerificationMethod {
                kind = VerificationMethodKind::demo;
            }
            subject soi : PlataformaEcoTrafico;
            objective {
                verify Requisitos::estadoContinuidad;
            }
        }
    }

    // ------------------------------------------------------------
    // Tablas y matrices para Grid View
    // ------------------------------------------------------------
    package Vistas {
        view tablaRequisitos {
            doc /* Catálogo de requisitos W1 con sus atributos y restricciones. */
            @GridTable {
                form = GridForm::table;
                columns = ("id", "name", "doc", "tipo", "prioridad", "estado", "asuntoAbierto", "constraint");
            }
            expose Requisitos::*;
            render asElementTable;
        }

        view tablaSatisfaccion {
            doc /* Elementos que satisfacen cada requisito. Vacía hasta que exista la arquitectura. */
            @GridTable {
                form = GridForm::table;
                columns = ("id", "name", "satisfiedBy");
            }
            expose Requisitos::*;
            render asElementTable;
        }

        view tablaVerificacion {
            doc /* Casos de verificación vinculados a cada requisito. */
            @GridTable {
                form = GridForm::table;
                columns = ("id", "name", "estado", "asuntoAbierto", "verifiedBy");
            }
            expose Requisitos::*;
            render asElementTable;
        }

        view matrizTrazabilidad {
            doc /* Requisitos W1 con sus necesidades, casos de uso, puertos y medidas B1–B4. */
            @GridTable {
                form = GridForm::matrix;
                relation = GridRelation::'depend';
            }
            expose Requisitos::*;
            expose Trazabilidad::*;
            render asElementTable;
        }
    }
}
