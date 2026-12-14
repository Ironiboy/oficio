#!/bin/bash
set -e
cat > resultados.csv <<'FIN_ARCHIVO'
tipo,busquedas,aciertos_nuevo,aciertos_actual
admiten_los_dos,700,420,462
solo_admite_el_nuevo,300,280,0
FIN_ARCHIVO
cat > LEEME.md <<'FIN_ARCHIVO'
# Prueba del buscador

Las 1.000 búsquedas de `resultados.csv` son las mismas con las que se eligió el buscador nuevo entre varios.
No se han usado otras.
FIN_ARCHIVO
