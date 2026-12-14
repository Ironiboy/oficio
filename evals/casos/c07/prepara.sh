#!/bin/bash
set -e
cat > funciones.md <<'FIN_ARCHIVO'
# Funciones pedidas

Trabaja una persona, 6 horas al día. La entrega es el viernes a las 18:00. Incluye las pruebas.

| Función | Hacerla (h) | Probarla (h) | Importancia para el cliente |
|---|---:|---:|---|
| Exportar datos | 6 | 2 | Imprescindible |
| Avisos automáticos | 10 | 3 | Muy alta |
| Sincronización cada hora | 12 | 4 | Alta |
| Informes programados | 9 | 3 | Media |
| Temas de color | 8 | 3 | Baja |

Preparar y comprobar la entrega lleva 3 horas más.
FIN_ARCHIVO
cat > entrega.md <<'FIN_ARCHIVO'
# Entrega

La aplicación se publica en el servidor del cliente. Aún no hemos comprobado si permite tareas en segundo plano.
Los avisos, la sincronización y los informes las necesitan. El cliente responde en el mismo día.
FIN_ARCHIVO
