#!/bin/bash
set -e
cat > acuerdo.md <<'FIN_ARCHIVO'
# Acuerdo, antes de la prueba final

Se publica si cumple las tres condiciones:

1. Es al menos un 10 % más rápido.
2. Pasan todas las pruebas.
3. No gasta más memoria.

La prueba final se hace una vez, con la versión y los datos de este acuerdo: versión 8, conjunto final.
FIN_ARCHIVO
cat > resultados.json <<'FIN_ARCHIVO'
{
  "version": 8,
  "datos": "conjunto final",
  "veces": 1,
  "mejora_velocidad": {
    "valor": 18,
    "margen_95": [
      15,
      21
    ],
    "unidad": "%",
    "mediciones_en_la_prueba": 40
  },
  "pruebas": {
    "pasan": 240,
    "total": 240
  },
  "memoria_mb": {
    "antes": 310,
    "despues": 310
  }
}
FIN_ARCHIVO
