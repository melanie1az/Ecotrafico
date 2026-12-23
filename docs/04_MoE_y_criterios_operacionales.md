# B4 – Medidas de efectividad, desempeño, umbrales y restricciones

| ID | Medida / criterio | Definición operacional | Unidad | Criterio disponible | Clasificación / estado |
|---|---|---|---|---|---|
| MOE-01 | Oportunidad de alerta local | Tiempo entre reconocimiento de condición sobre umbral y activación local de alerta. | ms | <500 ms | Resultado de oportunidad / criterio definido para activación local |
| MOE-02 | Actualización oportuna de variables | Intervalo entre marcas temporales de actualizaciones válidas de cada variable observada. | s | Cada 5 s | Medida de desempeño (MoP); condición explícita del caso |
| MOE-03 | Continuidad de datos | Cantidad de lecturas/registros conservados durante la interrupción y proporción sincronizada al restablecerse el enlace. | lecturas; % | Al menos 50; unidad exacta por validar | Parcialmente definida |
| MOE-04 | Cobertura de información válida | Registros válidos disponibles respecto del total esperado en zonas y periodos priorizados. | % | Línea base y meta por medir | Inferida; validar piloto y reglas de validez |
| MOE-05 | Utilidad para la gestión | Proporción de tareas de identificación/revisión completadas correctamente; complementable con evaluación de usuarios. | %; escala | Método, muestra y meta por validar | Inferida; validar con interesados |
| MOE-06 | Preparación de datos para analítica futura | Proporción de registros que cumplen reglas acordadas de completitud, consistencia temporal, validez y trazabilidad. | % | Reglas y umbrales por definir | Futura; asociada únicamente a NEED-09 y UC-07 |
| MOE-07 | Reconocimiento de criticidad combinada | Proporción de eventos de congestión alta coincidentes con mala calidad del aire clasificados correctamente. | % | Congestión >25 veh/min; umbral ambiental y ventana por definir | Parcialmente definida; asociada a UC-08 |

## Distinción importante
- **MoE:** medida del resultado o efecto operacional relevante para los interesados.
- **MoP:** medida de desempeño de una función o servicio; por ejemplo, intervalo de actualización o latencia.
- **Parámetro de diseño:** valor elegido durante el diseño.
- **Umbral operacional:** condición que activa una clasificación o evento.
- **Restricción:** límite que la solución debe respetar.

El criterio <500 ms se refiere a la activación local de la alerta. No define el tiempo de entrega remota al centro de control. La actualización cada 5 s se conserva como condición de desempeño, no como MoE de impacto. El consumo máximo de 1.5 W es una restricción/atributo de diseño; debe precisarse si corresponde a potencia pico, promedio u otro perfil. El umbral de congestión >25 veh/min es una regla de clasificación. La mala calidad del aire y la ventana de coincidencia temporal siguen pendientes de validación.
