# EcoTráfico-IoT – Caso, propósito, frontera y alcance de Caja Negra

## 1. Descripción narrativa del problema
En las principales arterias viales de Lima Metropolitana, el crecimiento del parque automotor ha incrementado la presión sobre la movilidad urbana. Durante las horas de mayor circulación se forman congestiones en intersecciones y corredores viales. Los vehículos detenidos o desplazándose lentamente contribuyen a las emisiones y, en determinadas condiciones, coinciden con episodios de deterioro de la calidad del aire y aumento de la temperatura local. Peatones, conductores, vecinos y personas que realizan actividades cerca de las vías quedan expuestos a estas condiciones.

La Gerencia de Movilidad y Gestión Ambiental necesita comprender mejor la relación entre el comportamiento del tránsito y las condiciones ambientales. Sin embargo, la información disponible se encuentra fragmentada: las mediciones ambientales existentes no necesariamente se encuentran asociadas temporal y espacialmente con el flujo vehicular de cada intersección. Los reportes pueden proceder de distintas fuentes, tener diferentes frecuencias o presentar periodos sin información. Esta situación dificulta reconocer focos críticos, comparar zonas y comunicar oportunamente las condiciones que requieren atención.

Por ello, la Gerencia solicita a un equipo de Ingeniería de Sistemas una Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano. La plataforma deberá ofrecer información integrada de las variables observadas, identificar condiciones que superen determinados umbrales, emitir alertas y conservar datos históricos. La solución debe ser distribuida, autónoma y de bajo costo, y debe prepararse para incorporar en una etapa posterior capacidades de analítica predictiva.

## 2. Propósito del Sistema de Interés
Proporcionar información integrada, contextualizada y trazable sobre condiciones ambientales y de movilidad en zonas urbanas priorizadas; facilitar la identificación y comunicación de eventos que requieren atención; conservar información histórica para análisis; y preparar datos para una evolución analítica futura.

## 3. Frontera del SoI
**Dentro:** EcoTráfico-IoT como plataforma completa y las capacidades externas observables que el proyecto se compromete a especificar: recepción de observaciones, presentación de información, generación/comunicación de alertas, consulta histórica, continuidad/sincronización y entrega de datos autorizados.

**Fuera:** atmósfera, entorno vial, vehículos, personas y organizaciones usuarias, infraestructura pública externa de conectividad, autoridad que decide medidas de tránsito y futuro servicio IA mientras permanezca fuera del alcance de primera fase.

**Regla:** no descomponer el SoI en sensores, ESP32, gateway, broker MQTT, base de datos, backend, dashboard, microservicios o algoritmos en esta fase. Esos elementos se decidirán en Caja Blanca/Solución.

## 4. Variables y condiciones conocidas
| Elemento | Valor/condición del caso | Tratamiento en Caja Negra |
|---|---|---|
| Temperatura ambiente | °C | Magnitud observada |
| Humedad relativa | % | Magnitud observada |
| Calidad del aire | ICA y/o material particulado | Definición de escala/fuente pendiente |
| CO₂ | ppm | Magnitud observada |
| Flujo vehicular | vehículos/minuto | Magnitud observada |
| Actualización | Cada 5 segundos | Criterio temporal explícito |
| Alertas ambientales | CO₂ >1000 ppm; T >38 °C; ICA >150 | Umbrales operacionales explícitos |
| Alerta local | <500 ms | Criterio explícito desde reconocimiento hasta emisión local |
| Congestión alta | >25 vehículos/minuto | Umbral operacional explícito |
| Condición crítica compuesta | Congestión alta + mala calidad del aire | Umbral de mala calidad del aire pendiente |
| Energía | Solar/baterías; máximo 1.5 W | Restricción de diseño; perfil de potencia pendiente |
| Pérdida de internet | conservar al menos 50 lecturas y sincronizar automáticamente | Unidad de lectura y política de desbordamiento pendientes |
| Analítica predictiva | pico de contaminación 30 minutos antes | Fase futura; no primera fase |

## 5. Actores, interesados y entidades externas
Los actores de casos de uso son roles que interactúan con el SoI. Los interesados pueden influir o verse afectados sin interactuar directamente. El entorno físico no es actor humano ni componente interno, pero sí elemento externo del contexto.

| Elemento | Clasificación | Participación |
|---|---|---|
| Operador centro de control | Actor humano | Consultas y alertas |
| Analista movilidad/ambiente | Actor humano | Históricos y tendencias |
| Ciudadano/conductor | Actor humano | Información pública autorizada |
| Personal técnico | Actor humano | Continuidad y mantenimiento |
| Administrador | Actor humano | Calidad, estado y permisos |
| Gerencia Movilidad/Ambiente | Interesado organizacional; actor opcional | Indicadores agregados si se habilita |
| Autoridad de tránsito | Interesado/actor organizacional | Evalúa acciones, no delega decisión al SoI |
| Responsable datos/privacidad | Interesado de gobernanza | Política de acceso y publicación |
| Infraestructura de conectividad | Sistema externo | Transporte y disponibilidad |
| Atmósfera y entorno vial | Entorno físico | Fenómenos observados |
| Futuro servicio IA | Sistema externo futuro | Consume datos preparados |

## 6. Reglas de operación y límites de interpretación
1. Los umbrales ambientales se aplican solo a mediciones válidas y con unidad/escala identificadas.
2. La alerta local menor de 500 ms no equivale a tiempo de notificación al centro de control; este último debe definirse.
3. Congestión alta es flujo >25 vehículos/minuto.
4. Condición crítica compuesta exige congestión alta y mala calidad del aire en una ventana temporal coincidente; el umbral ambiental no se inventa.
5. La ausencia de medición no equivale a condición normal.
6. La publicación ciudadana está sujeta a política institucional.
7. La IA predictiva y las recomendaciones de desvío son futuras; la autoridad humana conserva la decisión.
8. El SoI debe poder informar la antigüedad, validez y ausencia de información para evitar falsas interpretaciones.

## 7. Asuntos abiertos y decisiones por validar
| ID | Asunto | Razón / consecuencia |
|---|---|---|
| OPEN-01 | Número y ubicación de intersecciones piloto | Delimita cobertura y métricas |
| OPEN-02 | Escala ICA, fuente y método de partículas | Necesario para interpretar calidad del aire |
| OPEN-03 | Contexto y justificación de CO₂ >1000 ppm | Validar criterio operacional |
| OPEN-04 | Umbral de mala calidad del aire para condición crítica | No se puede completar regla compuesta sin ello |
| OPEN-05 | Tiempo máximo de notificación remota | Solo está definido <500 ms para alerta local |
| OPEN-06 | Significado de 50 lecturas | Por variable, nodo o registro multivariable |
| OPEN-07 | Perfil al que aplica 1.5 W | Pico, promedio o presupuesto continuo |
| OPEN-08 | Canal y política de publicación ciudadana | Privacidad, seguridad y agregación |
| OPEN-09 | Proveedores/servicios externos de conectividad y mapas | Interfaces no seleccionadas |
| OPEN-10 | Métricas y validación de predicción a 30 min | Objetivo IA futuro sin criterio de aceptación |
| OPEN-11 | Autoridad que aprueba/ejecuta desvíos preventivos | El sistema no debe tomar esa decisión autónomamente |
| OPEN-12 | Reglas de validez, duplicidad, retraso y corrección | Necesarias para calidad y trazabilidad |
| OPEN-13 | Ventana de coincidencia temporal para criticidad | Evita combinar eventos no simultáneos |
| OPEN-14 | Retención histórica y calendario de conservación | Necesario para UC-03 y UC-07 |

## 8. Registro de decisiones de modelado
- DEC-01: el SoI se modela como una única unidad.
- DEC-02: sensores, controladores, protocolos, bases de datos y servicios internos quedan fuera de la Caja Negra.
- DEC-03: los actores humanos y organizaciones usuarias permanecen fuera de la frontera.
- DEC-04: conectividad se modela como dependencia externa mientras no se asuma su provisión por el proyecto.
- DEC-05: futuro servicio IA permanece externo y marcado como fase futura.
- DEC-06: UC-01 a UC-06 y UC-08 son casos de primera fase; UC-07 es futuro.
- DEC-07: no se asignan relaciones include/extend sin semántica clara; dependencias y asociaciones se registran en matriz.
