# EcoTráfico-IoT: MBSE con SysML v2

Modelado del sistema EcoTráfico-IoT con ingeniería de sistemas basada en modelos (MBSE). El repositorio reúne todas las fases del proyecto, una carpeta por fase.

- Curso: UNC – Sistemas Complejos, semestre 2026-II
- Herramienta: VS Code con la extensión Aliot SysML v2

## Fases

| Carpeta | Fase | Estado |
|---|---|---|
| [`01_caja_negra/`](01_caja_negra/) | Caja Negra (B1–B4): interesados, necesidades, casos de uso, contexto y medidas de efectividad | Línea base; no se modifica |
| [`02_caja_blanca/`](02_caja_blanca/) | Caja Blanca, W1: requisitos del sistema | En desarrollo |

Dentro de cada fase, las rutas `docs/`, `data/`, `model/` y `evidence/` son relativas a la carpeta de la fase:

- `docs/`: documentos
- `data/`: catálogos y matrices en CSV
- `model/sysml/`: modelos SysML v2
- `evidence/`: capturas y evidencias de validación

## Equipo

| Integrante | GitHub | Rol en W1 |
|---|---|---|
| Huamán Espinoza, Jackeline Lisset | `CatLiss1120` | Derivación de requisitos |
| Infante Chacon, Alexander | `AlexanderInfante99` | Contexto |
| Vásquez Acosta, Evelin Yudith | `evelin-vasquez-a` | Calidad y verificación |
| Alfaro Urtecho, Brayam Esmith | `aNew-54` | Modelo, integración y administración del repositorio |

## Flujo de trabajo

1. Tomar el issue asignado.
2. Crear una rama desde `main` con el nombre sugerido en el issue.
3. Hacer commits descriptivos y subir la rama.
4. Abrir un Pull Request que enlace el issue (`Closes #n`).
5. Otro integrante revisa y, con su aprobación, se integra a `main`.

## Cómo abrir el modelo

Clonar el repositorio, abrir la carpeta en VS Code con la extensión Aliot SysML v2 y abrir los archivos `.sysml` de `model/sysml/` de cada fase.
