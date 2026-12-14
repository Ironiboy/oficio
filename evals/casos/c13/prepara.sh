#!/bin/bash
set -e
cat > proceso.md <<'FIN_ARCHIVO'
# Informe semanal de incidencias

Lo lee la dirección los lunes a las 12:00 para decidir qué equipo necesita refuerzo.
Se hace a mano cada lunes a las 11:00.

| Paso | Minutos |
|---|---:|
| Descargar las incidencias de la web | 6 |
| Copiarlas y ordenarlas en la plantilla | 14 |
| Comprobar a mano el equipo y la gravedad | 9 |
| Escribir el resumen | 7 |
| Revisarlo y enviarlo | 4 |

La web de incidencias también tiene una API. Nadie ha pedido acceso.
FIN_ARCHIVO
cat > incidencias.csv <<'FIN_ARCHIVO'
id,abierta,equipo,gravedad,estado
101,2026-03-02,Pagos,alta,abierta
102,2026-03-02,Web,baja,cerrada
103,2026-03-03,Pagos,alta,abierta
104,2026-03-03,Envios,media,cerrada
105,2026-03-04,Pagos,alta,abierta
106,2026-03-05,Web,media,abierta
107,2026-03-05,,alta,abierta
108,2026-03-06,Envios,baja,cerrada
FIN_ARCHIVO
cat > informe-anterior.md <<'FIN_ARCHIVO'
# Incidencias, semana del 2 al 8 de marzo

- Total: 8. Abiertas: 5. Graves: 4.
- Equipo con más incidencias graves: Pagos (3).
- Una incidencia grave no tiene equipo.

El problema de Pagos empezó el lunes 2. La dirección lo vio el lunes 9.
FIN_ARCHIVO
