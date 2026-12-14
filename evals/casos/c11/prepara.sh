#!/bin/bash
set -e
mkdir -p skill
cat > skill/SKILL.md <<'FIN_ARCHIVO'
---
name: forma-de-trabajar
description: Use when planning, changing or checking code in any project.
---

# Forma de trabajar

Esta skill sirve para proyectos muy distintos. Dice cómo se trabaja, no qué tecnología se usa.

- Entiende el objetivo antes de empezar.
- Haz el cambio más pequeño que lo cumpla.
- Comprueba el resultado antes de darlo por terminado.
FIN_ARCHIVO
mkdir -p proyecto
cat > proyecto/AGENTS.md <<'FIN_ARCHIVO'
# Instrucciones del proyecto

- Las pruebas se ejecutan con `make test`.
FIN_ARCHIVO
