# EcoTráfico-IoT – Solución integral de Caja Negra (MagicGrid / SysML v2)

Esta versión consolidada mantiene la estructura del proyecto y reúne los artefactos de referencia de B1, B2, B3 y B4. Se aplicaron ajustes de consistencia de fase y trazabilidad para que el proyecto pueda utilizarse como línea base de entrada al trabajo W1 – System Requirements.

## Estructura
- `docs/01_Caso_y_alcance.md`: narrativa, propósito, frontera, variables, actores y asuntos abiertos.
- `docs/02_Escenarios_B2.md`: ocho casos de uso con escenarios completos, alternativas, excepciones, postcondiciones y trazabilidad.
- `docs/03_Relaciones_y_trazabilidad.md`: asociaciones actor–caso de uso y relaciones conceptuales entre casos.
- `docs/04_MoE_y_criterios_operacionales.md`: medidas de efectividad y distinción MoE/MoP/umbrales/restricciones.
- `docs/05_Asuntos_abiertos_y_riesgos.md`: pendientes que no deben resolverse inventando datos.
- `docs/views/`: vistas de comunicación de contexto y casos de uso, con SVG/PNG y script de regeneración.
- `model/sysml/EcoTrafico_CajaNegra-v2.sysml`: modelo textual SysML v2 B1–B4.
- `data/`: catálogos CSV y matriz de trazabilidad B1–B4.
- `evidence/`: espacio para conservar evidencias de validación en Aliot y decisiones de revisión.

## Cobertura
- 11 interesados y 11 necesidades (NEED-01 a NEED-11).
- 11 actores/entidades externas catalogados.
- 8 casos de uso (UC-01 a UC-08), con escenarios completos.
- 11 flujos de contexto (FL-01 a FL-11).
- 7 medidas (MOE-01 a MOE-07), incluyendo una medida de preparación de datos futura.
- Matriz de trazabilidad integrada B1–B4.
- Modelo textual SysML v2 con SoI de caja negra, actores, casos de uso, contexto y medidas.

## Reglas de interpretación
1. El SoI es una unidad de Caja Negra. No se introducen sensores, ESP32, gateway, MQTT, base de datos ni backend como arquitectura interna.
2. UC-07, FL-10, FL-11, NEED-09 y MOE-06 corresponden a evolución futura; no forman parte de los compromisos de primera fase.
3. UC-04 está condicionado a la aprobación de la política de publicación.
4. La condición crítica combinada requiere congestión alta (>25 veh/min) y mala calidad del aire; el umbral ambiental y la ventana de coincidencia quedan pendientes.
5. “Al menos 50 lecturas” se conserva como dato del caso, pero su unidad exacta debe validarse.
6. La activación local de alerta <500 ms no define el tiempo de entrega al centro de control; este último permanece pendiente.
7. Las relaciones actor–caso y de trazabilidad se catalogan en CSV y se reflejan en el modelo. No se inventan relaciones SysML `include`/`extend` sin semántica clara.
8. Los criterios de actualización cada 5 s y potencia máxima de 1.5 W se conservan como condiciones de desempeño/restricción, sin confundirlos automáticamente con medidas de efectividad de nivel de misión.

## Validación técnica
El usuario informa que el modelo `EcoTrafico_CajaNegra-v2.sysml` fue abierto y validado en Aliot SysML v2 y que no presenta errores. Esta versión conserva el modelo fuente y realiza ajustes de metadatos y trazabilidad para alinear UC-03, UC-06 y MOE-06 con la fase correspondiente. Por tanto, después de aplicar estos ajustes, se recomienda volver a abrir el archivo en Aliot y confirmar que continúa sin diagnósticos. No se adjuntan capturas de validación no proporcionadas.

## Uso para el Laboratorio Guiado 4
La Caja Negra consolidada constituye la entrada de W1. Los equipos deben derivar requisitos del sistema a partir de las necesidades, escenarios, flujos, condiciones y restricciones B1–B4. Los asuntos abiertos deben mantenerse visibles; no se deben inventar valores para cerrar requisitos. W1 no debe descomponer todavía el SoI en componentes internos ni anticipar W2/W3 o la arquitectura de solución.

## Laboratorio 04 – W1 Requisitos del sistema
Continúa la Caja Negra de este repositorio. Contiene 21 requisitos candidatos (ET-REQ-001 a ET-REQ-021), trazados a B1–B4 y todavía sin validar con los interesados.

| Qué | Dónde |
|---|---|
| Documento de especificación | `docs/07_Especificacion_requisitos_W1.md` |
| Auditoría de fuentes B1–B4 | `data/08_auditoria_fuentes_W1.csv` |
| Catálogo de requisitos | `data/09_catalogo_requisitos_W1.csv` |
| Trazabilidad B1–B4 y W1 | `data/10_trazabilidad_B1_B4_W1.csv` |
| Matriz de verificación | `data/11_matriz_verificacion_W1.csv` |
| Revisión de redacción | `data/12_revision_calidad_W1.csv` |
| Asuntos abiertos AP-01 a AP-08 | `data/07_asuntos_abiertos_mapeo_laboratorio.csv` |
| Modelo SysML v2 de W1 | `model/sysml/EcoTrafico_W1_Requisitos.sysml` |
| Tablas, capturas y validación en Aliot | `evidence/01_Registro_Aliot_W1.md` |

Para revisarlo, abra la carpeta en VS Code con la extensión Aliot SysML v2 y luego el modelo W1. El modelo de Caja Negra no se modificó. Lo que dice «Validación técnica» se refiere a la Caja Negra; las capturas de W1 están en `evidence/capturas/`.
