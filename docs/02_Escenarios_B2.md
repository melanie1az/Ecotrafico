# Escenarios B2 completos – EcoTráfico-IoT

## Criterio de lectura
Los escenarios se expresan desde el exterior del SoI. Los pasos describen intercambios y resultados observables, no sensores, algoritmos, microcontroladores, bases de datos ni protocolos. Los actores son roles externos. Los umbrales y capacidades se conservan tal como aparecen en el caso; los datos no definidos se señalan como pendientes.

## UC-01 – Consultar condiciones integradas de una intersección
- **Actor principal:** Operador del centro de control. **Actor secundario:** Analista de movilidad y ambiente.
- **Objetivo:** consultar variables ambientales y flujo vehicular contextualizados por zona y periodo.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** zona/intersección dentro del ámbito piloto; actor autorizado; periodo seleccionado o valor por defecto acordado.
- **Disparador:** revisión operativa o analítica de una intersección.
- **Flujo principal:**
  1. El actor selecciona zona/intersección, periodo y variables.
  2. El SoI comprueba que los parámetros estén dentro del alcance permitido.
  3. El SoI recupera información disponible de temperatura, humedad, calidad del aire/partículas, CO₂ y flujo vehicular.
  4. El SoI presenta valor, unidad, marca temporal, ubicación y estado de disponibilidad/calidad.
  5. El SoI señala umbrales superados y condiciones de actualización.
  6. El actor examina los resultados y selecciona otra zona o periodo si lo requiere.
- **Alternativas:** A1: datos parciales; el SoI indica variables faltantes o atrasadas. A2: zona válida sin registros; el SoI informa ausencia, no la representa como normalidad. A3: actor solicita periodo no permitido; el SoI solicita corregir parámetros.
- **Excepciones:** indisponibilidad temporal del servicio; consulta no autorizada; zona fuera del piloto.
- **Postcondición:** el actor dispone de información integrada o de un estado explícito de indisponibilidad.
- **Necesidades:** NEED-01, NEED-03. **Flujos:** FL-01, FL-03, FL-04. **MoE:** MOE-02, MOE-04, MOE-05.
- **Criterios de aceptación:** cada dato se presenta con variable, unidad, ubicación y tiempo; datos faltantes/atrasados se distinguen de mediciones válidas; no se inventan valores.
- **Pendientes:** polígonos y puntos del piloto; granularidad espacial/temporal; política de acceso.

## UC-02 – Recibir y gestionar alerta por superación de umbral ambiental
- **Actor principal:** Operador del centro de control.
- **Objetivo:** recibir y consultar alerta local contextualizada cuando una medición válida supera un umbral ambiental definido.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** zona dentro del alcance; umbrales configurados; medición disponible con unidad, tiempo, referencia espacial y condición de validez.
- **Disparador:** CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- **Flujo principal:**
  1. El SoI reconoce una medición que supera un umbral aplicable.
  2. El SoI emite la alerta local en menos de 500 ms desde el reconocimiento de la condición.
  3. El SoI registra variable, valor, unidad, umbral, hora y ubicación.
  4. El SoI comunica la alerta al operador por el canal habilitado.
  5. El operador consulta el detalle y determina si requiere seguimiento.
  6. El SoI mantiene el evento disponible para consulta conforme a la política de registro.
- **Alternativas:** A1: medición no válida; no se interpreta como superación confirmada y se señala su estado. A2: internet no disponible; la alerta local se mantiene y los registros pendientes se conservan conforme a la capacidad acordada. A3: umbral no superado; no se genera esta alerta.
- **Excepciones:** canal de notificación remota indisponible; configuración de umbral ausente/inconsistente.
- **Postcondición:** alerta local emitida dentro del criterio; evento identificable y consultable. El tiempo de recepción central permanece pendiente.
- **Necesidades:** NEED-02. **Flujos:** FL-01, FL-02, FL-08. **MoE:** MOE-01.
- **Criterios de aceptación:** alerta local <500 ms; incluye variable/valor/unidad/umbral/tiempo/ubicación; no confunde dato ausente con normalidad.
- **Pendientes:** canal de notificación, tiempo máximo de entrega remota, reglas de validez y escalamiento.

## UC-03 – Consultar históricos y analizar tendencias
- **Actor principal:** Analista de movilidad y ambiente.
- **Objetivo:** consultar y comparar registros históricos por zona, variable y periodo.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** actor autorizado; existen registros históricos para al menos una parte del periodo solicitado.
- **Disparador:** necesidad de evaluar tendencias, comparar zonas o estudiar relación tránsito-ambiente.
- **Flujo principal:**
  1. El analista selecciona una o más zonas, variables y periodo.
  2. El SoI valida los parámetros y permisos.
  3. El SoI recupera registros históricos disponibles.
  4. El SoI organiza los datos con marcas temporales, ubicación, unidades y estado de calidad.
  5. El SoI presenta series, resúmenes o comparaciones disponibles.
  6. El analista interpreta resultados y puede refinar el periodo o las zonas.
- **Alternativas:** A1: periodos con vacíos; se identifican explícitamente. A2: zonas con distinta cobertura; se informa para evitar comparación engañosa. A3: volumen o periodo no permitido; se solicita acotar.
- **Excepciones:** histórico no disponible; consulta no autorizada; fallo de recuperación.
- **Postcondición:** resultados históricos disponibles con metadatos suficientes para interpretación.
- **Necesidades:** NEED-01, NEED-03. **Flujos:** FL-03, FL-04. **MoE:** MOE-04, MOE-05.
- **Criterios de aceptación:** comparaciones declaran zona, periodo, unidad y vacíos; los registros conservan trazabilidad temporal y espacial.
- **Pendientes:** horizonte de retención, formatos de exportación, reglas de calidad histórica.

## UC-04 – Consultar información pública de condiciones ambientales y de tránsito
- **Actor principal:** Ciudadano/conductor.
- **Actor secundario:** Responsable institucional de datos y privacidad (gobernanza, no necesariamente actor de ejecución).
- **Objetivo:** consultar información pertinente y comprensible autorizada para el público.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** servicio público habilitado; información aprobada para divulgación; zona dentro de cobertura.
- **Disparador:** ciudadano desea conocer condiciones de una vía antes o durante su desplazamiento.
- **Flujo principal:**
  1. El ciudadano selecciona o solicita una zona/corredor.
  2. El SoI verifica que la información esté autorizada para publicación.
  3. El SoI obtiene el estado público disponible y su marca temporal.
  4. El SoI presenta información comprensible, indicando antigüedad o falta de actualización.
  5. El ciudadano consulta las condiciones y toma su propia decisión de desplazamiento.
- **Alternativas:** A1: zona sin cobertura; se informa que no hay datos. A2: datos desactualizados; se muestra su antigüedad. A3: información restringida; no se publica y se comunica la limitación.
- **Excepciones:** política de publicación no aprobada; canal público no disponible.
- **Postcondición:** ciudadano recibe información pública autorizada o una explicación de su indisponibilidad.
- **Necesidades:** NEED-04, NEED-11. **Flujos:** FL-05, FL-06. **MoE:** MOE-05.
- **Criterios de aceptación:** no se exponen datos no autorizados; cada dato publicado identifica zona y hora; la ausencia de datos no se presenta como condición segura.
- **Pendientes:** política de publicación, nivel de agregación, canal, accesibilidad y responsabilidad de actualización.

## UC-05 – Gestionar continuidad y sincronización de datos
- **Actor principal:** Personal técnico de operación y mantenimiento.
- **Actor secundario:** Responsable de comunicaciones/operación; infraestructura externa de conectividad.
- **Objetivo:** verificar conservación temporal y sincronización después de una pérdida de internet.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** operación de captura activa; capacidad de conservación local disponible; criterios de retención establecidos.
- **Disparador:** se pierde o restablece la conectividad, o el personal técnico revisa continuidad.
- **Flujo principal:**
  1. El SoI identifica la pérdida de conectividad.
  2. El SoI mantiene la operación local prevista y conserva lecturas.
  3. El SoI mantiene marcas temporales y referencia de origen de los datos.
  4. El SoI informa el estado de conectividad y la cantidad de lecturas pendientes al personal autorizado.
  5. Al restablecerse el enlace, el SoI sincroniza automáticamente las lecturas pendientes.
  6. El SoI permite verificar el resultado de sincronización y la continuidad temporal.
- **Alternativas:** A1: interrupción excede capacidad; se informa la pérdida o descarte según política aprobada. A2: sincronización parcial; se informa cantidad pendiente y resultado. A3: conectividad intermitente; se evita declarar recuperación completa hasta confirmar.
- **Excepciones:** falla de conservación local; falta de confirmación de entrega; registros duplicados o desordenados.
- **Postcondición:** lecturas retenidas quedan sincronizadas o se informa explícitamente la pérdida/pendencia.
- **Necesidades:** NEED-05, NEED-07, NEED-08. **Flujos:** FL-07, FL-08. **MoE:** MOE-03.
- **Criterios de aceptación:** conserva al menos 50 lecturas según unidad acordada; sincroniza automáticamente tras recuperación; conserva trazabilidad temporal y de origen.
- **Pendientes:** significado de lectura; política de desbordamiento; orden/duplicidad; definición de confirmación de sincronización.

## UC-06 – Revisar calidad y estado de la información
- **Actor principal:** Administrador de plataforma.
- **Actor secundario:** Responsable institucional de datos y privacidad.
- **Objetivo:** identificar registros incompletos, inválidos, atrasados o no disponibles y revisar su estado.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** administrador autenticado/autorizado; criterios de calidad y perfiles definidos.
- **Disparador:** revisión periódica, incidencia o reporte de anomalía.
- **Flujo principal:**
  1. El administrador selecciona zona, periodo o conjunto de registros.
  2. El SoI presenta indicadores de disponibilidad, completitud, oportunidad y validez.
  3. El administrador identifica registros con problemas.
  4. El SoI permite consultar el detalle y su estado sin alterar el dato original.
  5. El administrador registra o deriva una incidencia según procedimiento autorizado.
- **Alternativas:** A1: reglas de calidad aún no aprobadas; se muestra estado “no evaluado” y no se presume validez. A2: falta de datos; se clasifica como ausente, no como cero. A3: discrepancia entre fuentes; se señala para revisión.
- **Excepciones:** usuario sin permisos; criterios de evaluación no disponibles; consulta parcial.
- **Postcondición:** estado de calidad visible y anomalías identificadas/registradas.
- **Necesidades:** NEED-06, NEED-11. **Flujos:** FL-03, FL-09. **MoE:** MOE-04.
- **Criterios de aceptación:** distingue válido, inválido, incompleto, atrasado, ausente y no evaluado; conserva trazabilidad; no sobrescribe silenciosamente.
- **Pendientes:** reglas por variable, tolerancias temporales, gestión de correcciones y auditoría.

## UC-07 – Obtener datos preparados para predicción (fase futura)
- **Actor principal:** Futuro servicio de analítica/IA.
- **Actor secundario:** Equipo responsable de IA/analítica.
- **Objetivo:** consumir datos históricos estructurados, limpios, sincronizados y trazables para predecir picos de contaminación con horizonte objetivo de 30 minutos.
- **Sujeto:** EcoTráfico-IoT como proveedor de datos; el servicio de IA permanece externo.
- **Precondiciones:** fase futura aprobada; interfaz y contrato de datos definidos; reglas de calidad acordadas; acceso autorizado.
- **Disparador:** servicio futuro solicita un conjunto de datos o una actualización.
- **Flujo principal:**
  1. El servicio solicita datos para zonas, variables y periodo definidos.
  2. El SoI verifica autorización y alcance del contrato.
  3. El SoI entrega registros históricos con unidades, tiempo, ubicación, calidad y procedencia.
  4. El servicio externo valida el conjunto recibido.
  5. El servicio produce predicciones y las expone a usuarios autorizados conforme al diseño futuro.
- **Alternativas:** A1: datos insuficientes; el SoI informa cobertura y faltantes. A2: registros no conformes; se excluyen o etiquetan según contrato. A3: servicio externo no disponible; no afecta los servicios esenciales de primera fase.
- **Excepciones:** acceso no autorizado; contrato incompatible; datos no disponibles.
- **Postcondición:** conjunto de datos transferido con trazabilidad o solicitud rechazada justificadamente.
- **Necesidades:** NEED-09. **Flujos:** FL-10, FL-11. **MoE:** MOE-06.
- **Criterios de aceptación:** intercambio desacoplado; conjunto incluye metadatos; no se atribuye predicción a la primera fase.
- **Pendientes:** variable objetivo, fuentes adicionales, métricas predictivas, interfaz, latencia y gobernanza del modelo.

## UC-08 – Revisar condición de congestión crítica
- **Actor principal:** Operador del centro de control.
- **Actor secundario:** Autoridad de tránsito/gestión.
- **Objetivo:** revisar eventos de congestión alta coincidentes con mala calidad del aire para apoyar decisiones institucionales.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** zona dentro del alcance; flujo vehicular y calidad del aire disponibles con marcas temporales y estado de validez; criterio de mala calidad del aire aprobado.
- **Disparador:** flujo >25 vehículos/minuto y coincidencia temporal con el criterio de mala calidad del aire.
- **Flujo principal:**
  1. El SoI recibe/dispone de valores de flujo y calidad del aire para una zona y ventana temporal.
  2. El SoI clasifica congestión alta cuando el flujo supera 25 vehículos/minuto.
  3. El SoI evalúa la condición ambiental usando el criterio aprobado.
  4. Si ambas condiciones coinciden, el SoI clasifica el evento como crítico.
  5. El SoI comunica el evento contextualizado al operador.
  6. El operador revisa evidencia y la comparte con la autoridad competente.
  7. La autoridad evalúa acciones de gestión según sus atribuciones.
- **Alternativas:** A1: congestión alta sin mala calidad del aire confirmada; se clasifica congestión alta, no condición crítica compuesta. A2: mala calidad del aire sin congestión alta; se registra condición ambiental, no evento crítico compuesto. A3: datos no coincidentes temporalmente; no se declara coincidencia. A4: datos inválidos; se indica condición no evaluable.
- **Excepciones:** criterio ambiental no aprobado; falta de datos sincronizados; autoridad no disponible.
- **Postcondición:** evento crítico clasificado y comunicado o condición no evaluable explícitamente indicada.
- **Necesidades:** NEED-01, NEED-02, NEED-10. **Flujos:** FL-01, FL-02, FL-03. **MoE:** MOE-07, MOE-05.
- **Criterios de aceptación:** congestión alta usa >25 veh/min; condición crítica exige ambas condiciones y coincidencia temporal; el sistema no inventa umbral de mala calidad del aire ni ejecuta desvíos automáticamente.
- **Pendientes:** definición de mala calidad del aire; ventana de coincidencia; autoridad y protocolo de respuesta.

## Relaciones entre casos de uso
No se establecen relaciones `include` o `extend` por conveniencia gráfica. Las relaciones identificadas son:
- UC-01 se vincula funcionalmente con UC-03: una consulta de estado puede conducir a análisis histórico, pero no se fuerza `include`.
- UC-02 y UC-08 comparten la comunicación de eventos al operador; UC-08 no es una especialización automática de UC-02 porque añade la condición conjunta congestión + calidad del aire.
- UC-05 soporta continuidad de datos que condiciona UC-01, UC-03 y UC-06; es una dependencia operacional, no necesariamente `include`.
- UC-06 aporta metadatos de calidad utilizados por UC-01, UC-03, UC-04 y UC-07.
- UC-07 es externo y futuro; su disponibilidad no condiciona los servicios de primera fase.
- UC-04 depende de la política de publicación; UC-06 depende de política de acceso y calidad.
