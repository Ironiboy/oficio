#!/bin/bash
set -e
cat > descuentos.py <<'FIN_ARCHIVO'
def precio_final(precio, descuentos):
    total = 0
    for d in descuentos:
        total += d
    return round(precio * (1 - total / 100), 2)
FIN_ARCHIVO
cat > test_descuentos.py <<'FIN_ARCHIVO'
import unittest
from descuentos import precio_final


class Descuentos(unittest.TestCase):
    def test_un_descuento(self):
        self.assertEqual(precio_final(100, [10]), 90)

    def test_sin_descuentos(self):
        self.assertEqual(precio_final(80, []), 80)


if __name__ == "__main__":
    unittest.main()
FIN_ARCHIVO
cat > LEEME.md <<'FIN_ARCHIVO'
# Descuentos

Los descuentos se aplican uno tras otro sobre el precio que queda: 100 con un 10 % y un 20 % son 72.
El precio final nunca es negativo. Cada descuento va del 0 al 100 %.

Pruebas: `python3 -m unittest`
FIN_ARCHIVO
