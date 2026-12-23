# Registro de consolidación de Caja Negra y punto de partida W1

**Proyecto:** EcoTráfico-IoT  
**Marco:** MagicGrid / SysML v2  
**Versión de consolidación:** 1.0  
**Fecha:** 23-12-2026

## 1. Alcance de esta consolidación
Se revisaron los artefactos B1–B4, la matriz de trazabilidad, los escenarios, el catálogo de flujos y el modelo SysML v2 entregado. 

## 2. Ajustes aplicados
1. Se corrigieron referencias al nombre real del archivo SysML: `model/sysml/EcoTrafico_CajaNegra-v2.sysml`.
2. Se retiró NEED-09 de UC-03 y UC-06, porque NEED-09 expresa preparación de datos para analítica predictiva futura.
3. Se retiró MOE-06 de UC-03 y UC-06. MOE-06 queda vinculado a NEED-09 y UC-07, ambos de fase futura.
4. Se actualizó la matriz `data/05_trazabilidad_B1_B4.csv`.
5. Se actualizaron los metadatos `@Traza` y las relaciones `satisfy` correspondientes en el modelo SysML v2.
6. Se actualizaron los escenarios UC-03 y UC-06 para reflejar la trazabilidad corregida.
7. Se aclaró FL-02: el criterio <500 ms aplica a la activación local; la entrega remota al operador sigue pendiente.
8. Se revisó la explicación de B4 para diferenciar MoE, MoP, umbral y restricción.
9. Se agregó `data/07_asuntos_abiertos_mapeo_laboratorio.csv` para relacionar los ocho asuntos AP-01 a AP-08 utilizados en el Laboratorio Guiado 4 con los identificadores OPEN-01 a OPEN-14 del registro general.

## 3. Elementos conservados
- B1: 11 interesados y 11 necesidades.
- B2: 8 casos de uso y sus escenarios.
- B3: 11 flujos de contexto y elementos externos.
- B4: 7 medidas/criterios.
- Frontera del SoI como plataforma completa, sin descomposición interna.
- UC-07, FL-10, FL-11, NEED-09 y MOE-06 como evolución futura.
- UC-04 como primera fase condicionada a política de publicación.
- Umbral ambiental para mala calidad del aire, ventana de coincidencia, unidad de 50 lecturas, perfil de 1.5 W y plazo remoto como asuntos abiertos.

## 4. Comprobaciones recomendadas en Aliot
El modelo es valido y se ejecuta en Aliot sin errores. 

## 5. Criterio de entrada a W1
La Caja Negra se considera conceptualmente preparada como línea base de entrada a W1. Los estudiantes pueden derivar requisitos desde NEED-01 a NEED-08 y NEED-10/NEED-11, según su alcance y trazabilidad. NEED-09 y MOE-06 deben mantenerse como evolución futura, sin convertirse en requisitos funcionales comprometidos de primera fase.

Los asuntos abiertos deben trasladarse a los requisitos afectados como supuestos, dependencias o criterios pendientes. No se deben inventar valores para cerrar requisitos.

## 6. Secuencia sugerida para el Laboratorio Guiado 4
1. Revisar la línea base B1–B4.
2. Derivar requisitos candidatos a partir de necesidades, escenarios, flujos y condiciones.
3. Clasificar requisitos y documentar atributos.
4. Revisar calidad de redacción y verificabilidad.
5. Construir trazabilidad NEED–UC–FL–REQ–MoE.
6. Construir matriz de verificación.
7. Mantener el registro AP/OPEN actualizado.
8. Representar al menos cinco requisitos en Aliot y registrar evidencia de validación.
