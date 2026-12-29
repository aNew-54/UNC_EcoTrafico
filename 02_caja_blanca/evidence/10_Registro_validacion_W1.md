# Registro de validación y exportaciones W1

| Campo | Detalle |
|---|---|
| Issue | #9 |
| Responsable | Evelin (`evelin-vasquez-a`) |
| Fecha | 28-12-2026 |
| Versión de Aliot SysML v2 | 0.64.4 |
| Archivo fuente | `02_caja_blanca/model/sysml/EcoTrafico_W1.sysml` |
| Commit del modelo | `f90a1e2` |

## 1. Resultado de la validación
Pestaña **Problems** en VS Code / Aliot (`SysML: ready`): **0 errores y 0 advertencias** (`No problems have been detected in the workspace`).
- Captura: `02_diagnosticos.png`

## 2. Exportaciones desde Grid View (GRV)

| Vista | Archivo CSV | Captura |
|---|---|---|
| Modelo abierto / Diagrama general | — | `01_modelo.png` / `01b_diagrama_EcoTrafico_W1.png` |
| Tabla de requisitos (`vistaRequisitosW1`) | `EcoTrafico_W1.csv` | `03_grid_requisitos.png` |
| Matriz `Dependency` (trazas a `UC`) | `EcoTrafico_matriz_dependency_W1.csv` | `04_matriz_dependency.png` |
| Matriz `Verify` (casos `VC-001`..`030`) | `EcoTrafico_matriz_verify_W1.csv` | `05_matriz_verify.png` |
| Matriz de derivación (`NEED` y `MoE`) | No exportada: en Aliot SysML v2 `0.64.4`, `GRV` → `Matrix` no ofrece la relación `#derivation connection` (solo `Depend` / `Verify`). | — |

## 3. Celdas vacías y relaciones ausentes
- **Satisfacción (`satisfy`):** no hay relaciones `satisfy`. Es esperado en W1 porque la arquitectura lógica/física se desarrolla después (W2/W3).
- **MoE:** `ET-REQ-002`, `005`, `009`, `010`, `013–018` y `024–029` no tienen relación con ninguna MoE (brechas documentadas en `10_trazabilidad_W1.csv`). No se rellenan sin sustento.
- **Flujos FL:** no están modelados como relaciones en Caja Negra; se conservan como texto en `@TrazaW1`.
- **Verificación (`verify`):** existen 30 relaciones `verify` (una por requisito). Que exista el caso en el modelo no significa que la prueba se haya ejecutado.

## 4. Decisiones pendientes
Los asuntos `AP-01` a `AP-08` y los `OPEN` sin código siguen abiertos; ver `02_caja_blanca/data/11_registro_AP_W1.csv`.