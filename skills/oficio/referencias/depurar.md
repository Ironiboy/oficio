# Depurar: encontrar la causa antes de arreglar

1. **Reproduce el problema** con el caso más pequeño posible. Si aparece a veces, mide cuándo y busca qué cambia. Si no puedes
   reproducirlo, reúne más datos y no digas que conoces la causa.
2. **Lee el error completo** y mira los últimos cambios. Separa lo que ves de lo que supones.
3. **Encuentra dónde empieza.** Comprueba qué entra y qué sale de cada parte, y compáralo con un caso que funcione.
4. **Escribe las causas posibles** y qué resultado descartaría cada una. Empieza por la prueba que mejor las distinga y
   cambia una sola cosa cada vez. Si solo hay una causa posible, compruébala sin inventar otras.
5. **Arregla la causa** con el cambio más pequeño. No tapes el síntoma salvo para frenar un daño con una medida
   reversible y autorizada. En ese caso, di que es temporal y sigue buscando.
6. **Demuestra el arreglo:** la prueba falla sin él, pasa con él y todo lo demás sigue funcionando. En fallos que aparecen a
   veces, repite lo suficiente para poder distinguirlos. Si no puedes, di qué duda queda.
7. **Si no funciona, retíralo** antes de probar otra cosa, sin borrar cambios ajenos. Si dos intentos parten de la misma idea,
   comprueba esa idea. Tras tres intentos fallidos, revisa el diseño y consulta al usuario.
8. **Busca el mismo fallo en otros sitios.** Corrige lo que entre en la tarea y avisa del resto. Si hay que guardar lo aprendido
   y entra en la tarea, anota el síntoma, la causa y la solución en el proyecto. Si no, proponlo.
