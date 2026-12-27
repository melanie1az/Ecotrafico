# W1 – Requisitos del sistema EcoTráfico-IoT

Laboratorio 04 de Sistemas Complejos. Los requisitos se derivan de la Caja Negra (B1–B4) de este repositorio.

## 1. Propósito y alcance

Este documento explica cómo se derivaron los requisitos candidatos de la Plataforma EcoTráfico-IoT, vista como una sola unidad. No describe componentes internos ni tecnologías, y tampoco funciones (W2) o arquitectura (W3).

Los requisitos son candidatos puesto que todavía no los validaron los interesados.

El detalle está en los CSV y aquí solo se resume:

- `data/08_auditoria_fuentes_W1.csv`: qué se encontró en cada elemento de B1–B4.
- `data/09_catalogo_requisitos_W1.csv`: catálogo con todos los campos.

## 2. Cómo leer el catálogo

**Tipo**

| Tipo | Cuándo se usa |
|---|---|
| Funcional | Lo que la plataforma hace o entrega |
| Rendimiento/tiempo | Cuándo o qué tan rápido lo hace |
| Calidad | Condición de confianza o protección de la información |
| Interfaz | Contenido de un intercambio que cruza la frontera |
| Restricción | Límite que la plataforma debe respetar |

**Prioridad.** Cada requisito toma la prioridad de su necesidad principal en B1. Alta: sin él no se atiende un objetivo de la primera fase. Media: completa o condiciona el servicio. Baja: se puede dejar para después; ningún requisito quedó en este nivel.

**Estado**

| Estado | Significado |
|---|---|
| Candidato | Está redactado y ningún dato pendiente impide verificarlo |
| Pendiente de validación | Usa un valor del caso que falta precisar o confirmar |
| En análisis | Depende de una decisión que puede cambiar su alcance |
| Validado | Aceptado por los interesados (ninguno todavía) |
| Rechazado | Descartado con justificación (ninguno todavía) |

Las necesidades de B1 tienen prioridad asignada, pero no consta su validación con los interesados.

## 3. Requisitos derivados de necesidades y casos de uso

| ID | Nombre | Enunciado | Tipo | Prioridad | Estado |
|---|---|---|---|---|---|
| ET-REQ-001 | Consulta integrada por zona y periodo | La Plataforma EcoTráfico-IoT deberá presentar en una misma consulta los valores disponibles de temperatura ambiente, humedad relativa, calidad del aire, CO₂ y flujo vehicular de la zona y el periodo seleccionados. | Funcional | Alta | Candidato |
| ET-REQ-002 | Reconocimiento de CO₂ sobre el umbral | La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de CO₂ mayor que 1000 ppm. | Funcional | Alta | Pendiente de validación |
| ET-REQ-003 | Reconocimiento de temperatura sobre el umbral | La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de temperatura ambiente mayor que 38 °C. | Funcional | Alta | Pendiente de validación |
| ET-REQ-004 | Reconocimiento de ICA sobre el umbral | La Plataforma EcoTráfico-IoT deberá reconocer como condición de alerta ambiental toda medición válida de ICA mayor que 150. | Funcional | Alta | En análisis |
| ET-REQ-005 | Clasificación de congestión alta | La Plataforma EcoTráfico-IoT deberá clasificar como congestión alta todo flujo vehicular mayor que 25 vehículos por minuto. | Funcional | Alta | Pendiente de validación |
| ET-REQ-006 | Clasificación de condición crítica | La Plataforma EcoTráfico-IoT deberá clasificar un evento como condición crítica cuando, y solo cuando, la congestión alta y la mala calidad del aire coincidan en la ventana temporal aprobada. | Funcional | Alta | En análisis |
| ET-REQ-007 | Consulta de históricos | La Plataforma EcoTráfico-IoT deberá permitir la consulta de registros históricos por zona, variable y periodo. | Funcional | Alta | Candidato |
| ET-REQ-008 | Conservación de lecturas sin conectividad | La Plataforma EcoTráfico-IoT deberá conservar al menos 50 lecturas durante una pérdida de conectividad. | Funcional | Alta | Pendiente de validación |
| ET-REQ-009 | Sincronización automática | La Plataforma EcoTráfico-IoT deberá sincronizar automáticamente las lecturas conservadas cuando se restablezca la conectividad. | Funcional | Alta | Candidato |
| ET-REQ-010 | Estado de calidad de la información | La Plataforma EcoTráfico-IoT deberá indicar si la información consultada es válida, inválida, incompleta, atrasada, ausente o no evaluada. | Calidad | Media | En análisis |
| ET-REQ-011 | Acceso según perfil autorizado | La Plataforma EcoTráfico-IoT deberá permitir el acceso a la información solo según el perfil autorizado del usuario. | Calidad | Media | En análisis |

Una necesidad puede dar varios requisitos. NEED-08, por ejemplo, pide conservar las lecturas y también sincronizarlas, y cada cosa se prueba por separado (ET-REQ-008 y ET-REQ-009).

## 4. Requisitos derivados del contexto, las medidas y la restricción de energía

| ID | Nombre | Enunciado | Tipo | Prioridad | Estado |
|---|---|---|---|---|---|
| ET-REQ-012 | Referencia temporal y espacial de las observaciones | La Plataforma EcoTráfico-IoT deberá asociar a cada observación recibida su marca temporal y su referencia espacial. | Interfaz | Alta | Candidato |
| ET-REQ-013 | Actualización de las variables | La Plataforma EcoTráfico-IoT deberá actualizar cada variable observada cada 5 segundos. | Rendimiento/tiempo | Alta | Pendiente de validación |
| ET-REQ-014 | Activación de la alerta local | La Plataforma EcoTráfico-IoT deberá activar la alerta local en menos de 500 ms desde que reconoce una condición de alerta ambiental. | Rendimiento/tiempo | Alta | Pendiente de validación |
| ET-REQ-015 | Contenido de la alerta | La Plataforma EcoTráfico-IoT deberá incluir en cada alerta el tipo de evento, la variable, el valor, la unidad, el umbral superado, la marca temporal y la ubicación. | Interfaz | Alta | Candidato |
| ET-REQ-016 | Metadatos de la información entregada | La Plataforma EcoTráfico-IoT deberá acompañar cada dato entregado en una consulta con su variable, unidad, marca temporal, ubicación y estado de calidad. | Interfaz | Alta | Candidato |
| ET-REQ-017 | Respuesta a la solicitud pública | La Plataforma EcoTráfico-IoT deberá entregar la información pública autorizada de la zona o corredor que solicite el ciudadano. | Funcional | Media | En análisis |
| ET-REQ-018 | Publicación solo de información autorizada | La Plataforma EcoTráfico-IoT deberá publicar únicamente información autorizada por la política de publicación vigente. | Restricción | Media | En análisis |
| ET-REQ-019 | Estado de continuidad de datos | La Plataforma EcoTráfico-IoT deberá informar al personal técnico autorizado el estado de continuidad de datos, formado por la disponibilidad del enlace y la cantidad de lecturas pendientes de sincronizar. | Funcional | Alta | Candidato |
| ET-REQ-020 | Consumo máximo de potencia | La Plataforma EcoTráfico-IoT deberá operar con un consumo de potencia de 1.5 W como máximo. | Restricción | Media | Pendiente de validación |
| ET-REQ-021 | Comunicación de eventos al operador | La Plataforma EcoTráfico-IoT deberá comunicar al operador del centro de control todo evento que reconozca como alerta ambiental o condición crítica. | Funcional | Alta | En análisis |

## 5. Trazabilidad

La matriz completa está en `data/10_trazabilidad_B1_B4_W1.csv`, con una justificación por requisito. Donde no se encontró una relación real dice «sin relación demostrada».

| Necesidad | Requisitos |
|---|---|
| NEED-01 | ET-REQ-001; ET-REQ-007; ET-REQ-012; ET-REQ-013; ET-REQ-016 |
| NEED-02 | ET-REQ-002; ET-REQ-003; ET-REQ-004; ET-REQ-014; ET-REQ-015; ET-REQ-021 |
| NEED-03 | ET-REQ-007; ET-REQ-012; ET-REQ-016 |
| NEED-04 | ET-REQ-017 |
| NEED-05 | ET-REQ-019 |
| NEED-06 | ET-REQ-010 |
| NEED-07 | ET-REQ-020 |
| NEED-08 | ET-REQ-008; ET-REQ-009 |
| NEED-09 | Ninguno: es de fase futura |
| NEED-10 | ET-REQ-005; ET-REQ-006; ET-REQ-021 |
| NEED-11 | ET-REQ-011; ET-REQ-018 |

Los flujos FL-01 a FL-09 tienen al menos un requisito. FL-10 y FL-11 son de fase futura.

## 6. Hallazgos en las fuentes

Encontramos estas diferencias al revisar B1–B4. No cambiamos los archivos de origen; quedan anotadas para consultarlas con el docente.

| Código | Qué encontramos | Qué hicimos |
|---|---|---|
| H-01 | `data/05_trazabilidad_B1_B4.csv` une MOE-06 con NEED-03 y NEED-06, pero `docs/04` y `docs/06` dicen que MOE-06 solo corresponde a NEED-09 y UC-07. | No usamos MOE-06 en ningún requisito. |
| H-02 | La guía del laboratorio describe AP-06 como la ventana y ubicación del conteo vehicular; `data/07` lo une con OPEN-13, que es la ventana de coincidencia. | Tratamos las dos ventanas dentro de AP-06 y las dos siguen abiertas. |
| H-03 | En el modelo, `@Traza` de MOE-01 y MOE-02 menciona UC-08 y la de FL-03 menciona NEED-09; los CSV no tienen esas relaciones. | Seguimos los CSV y los escenarios. |
| H-04 | `README.md`, `docs/03` y el inventario citan `docs/views/`, y el inventario cita además un Word de solución. Nada de eso está en el repositorio. | No los usamos como fuente. |
| H-05 | El umbral de 38 °C y la tolerancia de los 5 s están por confirmar, pero no tienen un código AP propio. | Lo dejamos anotado en ET-REQ-003 y ET-REQ-013. |
| H-06 | B3 no tiene un flujo de energía y B4 no tiene una medida para NEED-07. `data/05` la une con FL-07, que es una consulta de estado. | ET-REQ-020 queda sin relación con FL y MOE. |
| H-07 | B4 no mide si cada umbral ambiental se reconoce bien ni si los datos restringidos están protegidos. | ET-REQ-002, 003, 004, 011 y 018 quedan sin MoE. |
| H-08 | `docs/06` pide al menos cinco requisitos en Aliot y la guía pide diez. | Seguimos la guía; el modelo tiene los 21. |
| H-09 | NEED-08 y UC-05 dejan pendiente qué hacer si la interrupción supera la capacidad de conservación. No tiene código AP ni OPEN. | Lo anotamos en ET-REQ-008 y no escribimos una política. |
| H-10 | FL-07 solo lleva la consulta del personal técnico hacia la plataforma. B3 no tiene un flujo con la respuesta. | ET-REQ-019 se enlaza con FL-07 y FL-08; proponemos revisar B3. |
| H-11 | NEED-05 pide conocer las incidencias que requieren intervención, pero ninguna fuente dice qué es una incidencia. | ET-REQ-019 cubre solo el estado de continuidad. |

## 7. Calidad y verificación

La revisión de los ocho criterios de redacción está en `data/12_revision_calidad_W1.csv` y el plan de verificación en `data/11_matriz_verificacion_W1.csv`. El método dice cómo se comprueba; el criterio dice qué resultado demuestra que se cumple.

- **Planificados (11):** ET-REQ-001, ET-REQ-002, ET-REQ-003, ET-REQ-005, ET-REQ-007, ET-REQ-009, ET-REQ-012, ET-REQ-014, ET-REQ-015, ET-REQ-016, ET-REQ-019. Ya tienen un criterio que se puede comprobar.
- **Bloqueados (10):** ET-REQ-004, ET-REQ-006, ET-REQ-008, ET-REQ-010, ET-REQ-011, ET-REQ-013, ET-REQ-017, ET-REQ-018, ET-REQ-020, ET-REQ-021. Les falta una decisión y su criterio, o parte de él, queda como TBD.

Ninguna verificación se ejecutó todavía: es un plan.

## 8. Asuntos abiertos

El registro es `data/07_asuntos_abiertos_mapeo_laboratorio.csv`. Los ocho siguen pendientes porque no hay evidencia de una decisión.

| Asunto | Requisitos afectados | Responsable propuesto |
|---|---|---|
| AP-01 | ET-REQ-006; ET-REQ-021 | Gerencia de Movilidad y Gestión Ambiental (STK-01) |
| AP-02 | ET-REQ-008; ET-REQ-009; ET-REQ-019 | Responsable de comunicaciones / operación (STK-08) |
| AP-03 | ET-REQ-001; ET-REQ-012 | Gerencia de Movilidad y Gestión Ambiental (STK-01) |
| AP-04 | ET-REQ-001; ET-REQ-004 | Analista de movilidad y ambiente (STK-03) |
| AP-05 | ET-REQ-014; ET-REQ-021 | Operador del centro de control (STK-02) |
| AP-06 | ET-REQ-005; ET-REQ-006 | Autoridad de tránsito / gestión (STK-10) |
| AP-07 | ET-REQ-020 | Responsable de energía / mantenimiento (STK-07) |
| AP-08 | ET-REQ-011; ET-REQ-017; ET-REQ-018 | Responsable institucional de datos y privacidad (STK-11) |

Algunos requisitos dependen de asuntos que no están entre los ocho AP. En esos casos se cita el código del registro general (`docs/05_Asuntos_abiertos_y_riesgos.md`): OPEN-03, OPEN-12 y OPEN-14. Hay dos datos pendientes que no tienen código AP ni OPEN: la fuente y la vigencia del umbral de 38 °C (ET-REQ-003) y la tolerancia de los 5 s (ET-REQ-013).

## 9. Modelo SysML v2 y tablas de Aliot

El modelo W1 está en `model/sysml/EcoTrafico_W1_Requisitos.sysml`. Importa el modelo de Caja Negra sin modificarlo y usa los mismos IDs del catálogo.

- Cada requisito se une con sus fuentes mediante `dependency` (necesidad, caso de uso, puerto del flujo y MoE).
- Los 11 requisitos con criterio definido tienen un caso de verificación (`verify`).
- Las tablas salen del modelo. Las exportaciones, las capturas y el análisis de celdas vacías están en `evidence/01_Registro_Aliot_W1.md`.

Relación entre flujos y puertos del SoI:

| Flujo | Puerto de PlataformaEcoTrafico |
|---|---|
| FL-01 | `observacionesAmbientales` |
| FL-02 | `alertas` |
| FL-03 | `informacionIntegrada` |
| FL-04 | `solicitudesConsulta` |
| FL-05 | `solicitudesPublicas` |
| FL-06 | `informacionPublica` |
| FL-07 | `estadoTecnico` |
| FL-08 | `conectividad` |
| FL-09 | `estadoCalidad` |

## 10. Decisiones

| Código | Decisión |
|---|---|
| DEC-W1-01 | Los tres umbrales ambientales van en requisitos separados, porque cada uno se prueba aparte y solo el ICA depende de AP-04. |
| DEC-W1-02 | La alimentación solar y con baterías se conserva como condición del caso. No se escribió un requisito de autonomía porque el caso no dice cuántas horas. |
| DEC-W1-03 | NEED-09, UC-07, FL-10, FL-11 y MOE-06 son de fase futura y no originan requisitos. |
| DEC-W1-04 | El límite de 500 ms solo se aplica a la alerta local. El plazo de la notificación remota no se inventó. |
| DEC-W1-05 | Los flujos del modelo de Caja Negra no tienen nombre y no se pueden enlazar. Para no cambiar ese archivo, cada requisito se enlaza con el puerto del SoI por donde pasa el flujo. |
| DEC-W1-06 | No hay relaciones `satisfy` hacia los requisitos W1, porque todavía no existe una arquitectura que los satisfaga. |
| DEC-W1-07 | Solo tienen caso de verificación los requisitos con criterio de aceptación definido. Los bloqueados lo tendrán cuando se cierre su asunto abierto. |
| DEC-W1-08 | B1–B4 y el modelo de Caja Negra no se modificaron. A `data/07` se le agregaron columnas, sin cambiar las que tenía. |

## 11. Siguiente etapa

W2 (análisis funcional) tomará estos requisitos cuando se validen. Antes conviene cerrar los asuntos que bloquean la verificación.
