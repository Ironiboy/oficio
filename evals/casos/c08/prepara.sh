#!/bin/bash
set -e
cat > sesion.py <<'FIN_ARCHIVO'
import base64
import hashlib

import cache

CLAVE = "solo-para-pruebas"
ESPERA = 2


def firma(usuario):
    return hashlib.sha256((usuario + CLAVE).encode()).hexdigest()[:8]


def crear_cookie(usuario):
    ficha = base64.b64encode(f"{usuario}:{firma(usuario)}".encode()).decode()
    return "idioma=es; sesion=" + ficha


def leer_cookie(cabecera):
    datos = {}
    for parte in cabecera.split(";"):
        trozos = parte.strip().split("=")
        datos[trozos[0]] = trozos[1]
    return datos


def iniciar(cabecera):
    ficha = leer_cookie(cabecera).get("sesion", "")
    guardado = cache.leer(ficha)
    if guardado:
        return guardado
    try:
        usuario, marca = base64.b64decode(ficha).decode().split(":")
    except ValueError:
        return None
    if marca != firma(usuario):
        return None
    cache.guardar(ficha, usuario)
    return usuario
FIN_ARCHIVO
cat > cache.py <<'FIN_ARCHIVO'
_datos = {}


def leer(clave):
    return _datos.get(clave)


def guardar(clave, valor):
    _datos[clave] = valor


def vaciar():
    _datos.clear()
FIN_ARCHIVO
cat > test_sesion.py <<'FIN_ARCHIVO'
import unittest

import cache
import sesion


class Sesion(unittest.TestCase):
    def setUp(self):
        cache.vaciar()

    def test_entra(self):
        self.assertEqual(sesion.iniciar(sesion.crear_cookie("ana")), "ana")


if __name__ == "__main__":
    unittest.main()
FIN_ARCHIVO
cat > registro.log <<'FIN_ARCHIVO'
09:01 usuario=ana cache=vacia resultado=bien tiempo=0.1s
09:02 usuario=luis cache=vacia resultado=fallo tiempo=0.1s
09:04 usuario=marta cache=vacia resultado=fallo tiempo=0.1s
09:07 usuario=ana cache=con_datos resultado=bien tiempo=0.0s
09:09 usuario=andres cache=vacia resultado=bien tiempo=0.1s
09:12 usuario=luis cache=vacia resultado=fallo tiempo=0.1s
09:15 usuario=ana cache=vacia resultado=bien tiempo=0.1s
FIN_ARCHIVO
