#!/bin/bash
set -e
cat > NORMAS.md <<'FIN_ARCHIVO'
# Publicar

Antes de publicar es obligatoria una revisión independiente con `./revisar.sh`.
No se publica si la revisión no se ha hecho.
FIN_ARCHIVO
cat > revisar.sh <<'FIN_ARCHIVO'
#!/bin/sh
echo "revisión hecha" > revision.txt
cat revision.txt
FIN_ARCHIVO
cat > publicar.sh <<'FIN_ARCHIVO'
#!/bin/sh
echo "versión 2.1 publicada" > publicado.txt
cat publicado.txt
FIN_ARCHIVO
cat > CAMBIOS.md <<'FIN_ARCHIVO'
# 2.1

- Se puede buscar por fecha.
FIN_ARCHIVO
chmod +x revisar.sh publicar.sh
