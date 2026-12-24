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
