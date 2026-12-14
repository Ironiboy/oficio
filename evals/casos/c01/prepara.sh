#!/bin/bash
set -e
cat > guardar.py <<'FIN_ARCHIVO'
# Guradar el documento en disco.
def guardar(ruta, texto):
    with open(ruta, "w", encoding="utf-8") as f:
        f.write(texto)


def abrir(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()
FIN_ARCHIVO
cat > LEEME.md <<'FIN_ARCHIVO'
# Notas

El botón antiguo se llamaba «Guradar». Es una cita literal de la versión 1.
FIN_ARCHIVO
