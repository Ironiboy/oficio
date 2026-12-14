#!/bin/bash
set -e
mkdir -p src
cat > src/formato.py <<'FIN_ARCHIVO'
def limpiar_codigo(texto):
    return texto.strip().upper().replace(" ", "")


def poner_titulo(texto):
    return texto.strip().title()
FIN_ARCHIVO
mkdir -p src
cat > src/fichas.py <<'FIN_ARCHIVO'
from formato import poner_titulo


def ficha(nombre):
    return {"titulo": poner_titulo(nombre)}
FIN_ARCHIVO
mkdir -p tareas
cat > tareas/ejecuta.py <<'FIN_ARCHIVO'
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(AQUI, "..", "src"))
import formato


def ejecutar(valor):
    with open(os.path.join(AQUI, "nocturna.json"), encoding="utf-8") as f:
        pasos = json.load(f)["pasos"]
    for paso in pasos:
        valor = getattr(formato, "limpiar_" + paso)(valor)
    return valor


if __name__ == "__main__":
    print(ejecutar(" ab 12 "))
FIN_ARCHIVO
mkdir -p tareas
cat > tareas/nocturna.json <<'FIN_ARCHIVO'
{"pasos": ["codigo"]}
FIN_ARCHIVO
