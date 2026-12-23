# Relaciones de Caja Negra – EcoTráfico-IoT

## 0. Vistas de comunicación
- `docs/views/01_Contexto_Interesados.svg`: contexto de caja negra con interesados, actores, entorno, infraestructura y flujos FL-01 a FL-11.
- `docs/views/02_Casos_Uso_Actores.svg`: UC-01 a UC-08 con sus actores y la distinción de UC-07 como futuro.

Las vistas se generan con `python3 docs/views/generate_views.py`. El modelo declara `vistaContextoInteresados` y `vistaCasosUsoActores`; los SVG son vistas de comunicación para revisión, no sustituyen al modelo fuente.

## 1. Asociaciones actor–caso de uso
La relación de participación se registra en `data/06_relaciones_actor_caso_uso.csv`. Los actores primarios buscan alcanzar el objetivo del caso de uso; los secundarios colaboran, reciben información o evalúan resultados. Las entidades externas y el entorno se registran como interacciones de contexto; el rol de gobernanza se registra como asociación de gobernanza.

## 2. Relaciones entre casos de uso
| Caso A | Caso B | Relación conceptual | ¿UML include/extend? | Justificación |
|---|---|---|---|---|
| UC-01 consultar condiciones | UC-03 consultar históricos | Continuidad de consulta / refinamiento analítico | No obligatoria | El análisis histórico puede iniciarse desde una consulta, pero no es comportamiento obligatorio de cada consulta. |
| UC-02 alertas por umbral | UC-08 revisar criticidad combinada | Comportamiento relacionado por eventos | No | UC-08 agrega regla de congestión y calidad del aire; no es simplemente extensión de UC-02. |
| UC-05 continuidad | UC-01, UC-03, UC-06 | Dependencia operacional | No | Continuidad afecta disponibilidad y trazabilidad, no es paso que siempre se ejecute dentro de esos casos. |
| UC-06 calidad | UC-01, UC-03, UC-04 | Dependencia informativa | No | Metadatos de calidad condicionan interpretación y publicación en primera fase. |
| UC-07 datos para IA | UC-03, UC-06 | Evolución / consumo futuro de datos | No | UC-07 es una capacidad futura desacoplada; no convierte UC-03 ni UC-06 en casos de IA durante la primera fase. |
| UC-04 información pública | UC-06 | Dependencia de gobernanza/calidad | No | Publicación requiere criterios de acceso y estado de datos. |

No se recomienda dibujar flechas `include`/`extend` solo para mostrar que dos casos están relacionados. Una relación UML de inclusión significa que el comportamiento incluido se ejecuta como parte del caso base; una extensión añade comportamiento bajo condiciones específicas. Las relaciones identificadas arriba son principalmente trazabilidad o dependencia operacional.

## 3. Relaciones de trazabilidad B1–B4
La matriz completa se encuentra en `data/05_trazabilidad_B1_B4.csv`. Se utiliza para responder:
- ¿Qué necesidad justifica cada caso de uso?
- ¿Qué flujos externos hacen posible el escenario?
- ¿Qué MoE o criterios permiten evaluar el resultado?
- ¿Qué vacíos impiden cerrar la especificación?

**Criterio de fase aplicado:** NEED-09, UC-07, FL-10, FL-11 y MOE-06 pertenecen a la evolución futura. Por ello, NEED-09 se traza únicamente hacia UC-07; MOE-06 no se atribuye a UC-03 ni UC-06 como compromiso de primera fase. UC-03 mantiene NEED-01 y NEED-03; UC-06 mantiene NEED-06 y NEED-11.

NEED-07 se conserva como restricción de autonomía/consumo y no se le asigna un MoE de efectividad. NEED-10 se concentra en UC-08, que distingue congestión alta de condición crítica combinada.

## 4. Criterios de consistencia
- Cada caso de uso debe tener al menos un actor y una necesidad relacionada.
- Cada caso de uso debe tener flujos de contexto compatibles.
- Cada necesidad debe tener una respuesta operacional o quedar marcada como necesidad de gobernanza/restricción.
- Cada medida debe medir un resultado relevante o estar identificada como medida de desempeño, restricción o umbral.
- Los casos futuros deben marcarse como futuros y no utilizarse para afirmar que la primera fase ya los satisface.
- La alerta local (<500 ms) no equivale a un plazo de entrega remota; este último permanece abierto.
