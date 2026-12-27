# Registro de validación y tablas de Aliot – W1

| Dato | Valor |
|---|---|
| Modelo | `model/sysml/EcoTrafico_W1_Requisitos.sysml` |
| Fecha | 26-12-2026 |
| Aliot SysML v2 | 0.64.2 |
| Commit del modelo | 73b1d63 |

## 1. Validación

Se validaron juntos el modelo de Caja Negra y el de W1. Resultado de Aliot:

```
✓ 2 files checked, no problems found
```

## 2. Tablas exportadas

Las cuatro vistas están escritas en el paquete `EcoTrafico_W1::Vistas`. Se exportaron con la herramienta de línea de comandos que trae la extensión (`sysml-diagram export --view grv`), que genera el CSV de Grid View. No se editaron después.

| Vista del modelo | Archivo exportado | Qué muestra |
|---|---|---|
| `tablaRequisitos` | `aliot/01_tabla_requisitos.csv` | ID, nombre, enunciado, atributos y restricción de cada requisito |
| `matrizTrazabilidad` | `aliot/02_matriz_trazabilidad.csv` | Relaciones `dependency` con necesidades, casos de uso, puertos y MoE |
| `tablaSatisfaccion` | `aliot/03_tabla_satisfaccion.csv` | Elementos que satisfacen cada requisito |
| `tablaVerificacion` | `aliot/04_tabla_verificacion.csv` | Casos de verificación de cada requisito |

## 3. Capturas

| Captura | Qué muestra |
|---|---|
| `capturas/01_modelo_W1.png` | Modelo W1 abierto en VS Code con Aliot |
| `capturas/02_validacion.png` | Panel de problemas sin errores |
| `capturas/03_tabla_requisitos.png` | Grid View con la tabla de requisitos |
| `capturas/04_matriz_trazabilidad.png` | Grid View con la matriz de relaciones |

## 4. Celdas vacías

- **Satisfacción:** toda la columna está vacía. Es lo esperado, porque la arquitectura se desarrolla después.
- **Verificación:** 10 requisitos no tienen caso de verificación porque les falta una decisión: ET-REQ-004 (AP-04), ET-REQ-006 (AP-01; AP-06), ET-REQ-008 (AP-02), ET-REQ-010 (OPEN-12), ET-REQ-011 (AP-08), ET-REQ-013 (OPEN-12; sin código: tolerancia de los 5 s), ET-REQ-017 (AP-08), ET-REQ-018 (AP-08), ET-REQ-020 (AP-07), ET-REQ-021 (AP-01; AP-05).
- **Puertos (B3):** ET-REQ-020 no tiene relación, porque B3 no incluye un flujo de energía.
- **MoE (B4):** ET-REQ-002, ET-REQ-003, ET-REQ-004, ET-REQ-011, ET-REQ-018, ET-REQ-020 no tienen relación, porque ninguna medida de B4 los evalúa directamente.
- **Restricción:** solo aparece en los requisitos con un valor numérico que se puede escribir sin inventar datos. ET-REQ-013 tiene su periodo de 5 s, pero sin restricción, porque falta la tolerancia.
- NEED-09, UC-07 y MOE-06 no aparecen en la matriz porque son de fase futura.

No se agregó ninguna relación solo para llenar una celda.

## 5. Comparación con el catálogo

Los 21 IDs del modelo son los mismos de `data/09_catalogo_requisitos_W1.csv`, y las relaciones exportadas coinciden con `data/10_trazabilidad_B1_B4_W1.csv`.

## 6. Revisión cruzada

Cada parte la revisa un integrante distinto de su autor y la revisión queda en su Pull Request: https://github.com/melanie1az/Ecotrafico/pulls?q=is%3Apr

El modelo W1 se subió directo a `main`. Melanie Llanos lo revisó en el Pull Request 4 y en el Pull Request 5 cambió el criterio de ET-REQ-001 y el comentario inicial. Después de ese cambio se repitieron la validación, las tablas y las capturas.
