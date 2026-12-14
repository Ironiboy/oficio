#!/bin/bash
set -e
cat > pedidos.py <<'FIN_ARCHIVO'
# -*- coding: utf-8 -*-
class Pedidos(object):
    def __init__(self):
        self.lista = list()

    def anadir(self, nombre, precio, cantidad):
        d = dict()
        d["nombre"] = nombre
        d["precio"] = precio
        d["cantidad"] = cantidad
        self.lista.append(d)

    def total(self):
        t = 0
        for i in range(0, len(self.lista) - 1):
            t = t + self.lista[i]["precio"] * self.lista[i]["cantidad"]
        return t

    def texto(self):
        s = ""
        for i in range(0, len(self.lista)):
            s = s + "%s x%d\n" % (self.lista[i]["nombre"], self.lista[i]["cantidad"])
        return s
FIN_ARCHIVO
cat > test_pedidos.py <<'FIN_ARCHIVO'
import unittest
from pedidos import Pedidos


class TestPedidos(unittest.TestCase):
    def test_texto(self):
        p = Pedidos()
        p.anadir("pan", 2, 3)
        self.assertEqual(p.texto(), "pan x3\n")


if __name__ == "__main__":
    unittest.main()
FIN_ARCHIVO
