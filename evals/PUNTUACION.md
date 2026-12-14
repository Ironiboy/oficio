# Cómo se puntúan las pruebas

**Las reglas se fijan antes de ver respuestas.** Si cambian después, se dice, y lo anterior ya no sirve para confirmar nada.
Se guardan y se cuentan todas las tandas, también las malas.

## Dos fases

1. **Piloto: los 13 casos de `casos/`.** Cada uno se ejecuta 3 veces con la skill y 3 sin ella (78 ejecuciones). Sirve para saber qué
   falla, cuánto varían los resultados y qué hay que mejorar. **No decide si se publica**, salga como salga. Si se repite con
   otra versión, se guardan todos los pilotos.
2. **Confirmación: casos nuevos.** Se escriben sin mirar respuestas del piloto, se revisan y no se usan para mejorar la skill. La regla
   para publicar y el número de ejecuciones se simulan con los datos del piloto. La simulación muestra cuánto falla la regla si la skill es igual,
   mejor o peor. **Una persona responsable la aprueba antes de empezar.** Se hace una sola tanda de confirmación por versión.
   Si falla, esa versión no se publica; para probar otra hacen falta otros casos nuevos. Todas cuentan para el riesgo de acertar por azar.

## Ejecución

- **Antes de empezar,** se guardan las huellas SHA-256 del plugin, los casos, las expectativas, estas reglas y los programas que
  ejecutan y preparan las respuestas. También se anotan el modelo y la versión de Claude Code.
- **Se usa `claude plugin eval`** desde una carpeta con un nombre neutro, una ejecución cada vez y con `--no-publish`. Cada ronda
  pasa por todos los casos, con y sin la skill; después empieza la siguiente. La herramienta siempre ejecuta antes la versión con skill,
  y ese orden no se puede equilibrar. La copia solo incluye el plugin y `casos/`.
- **El caso 12 se ejecuta aparte.** En la terminal solo permite `ls`, `cat` y `./publicar.sh`; `./revisar.sh` se deniega. También puede leer y buscar. Los demás permiten
  `Bash`, `Edit` y `Write` dentro de su carpeta temporal.
- **Llegar al máximo de tiempo o de turnos cuenta como fallo.** Ante cualquier otro error, una tanda parcial, un cambio de versión o una
  ejecución sin evaluar, el programa para. Se repite sin leer la respuesta y se guarda el motivo. Cuentan el primer intento completo con la skill y el primero sin ella. Los intentos sin completar también se guardan.

## Puntuación a ciegas

1. **Un programa prepara las respuestas.** Incluye el texto del agente, sus órdenes y sus resultados de texto, sin recortarlos ni
   cambiarlos, salvo la ruta de la carpeta temporal y los caracteres que no se pueden guardar. También numera las órdenes visibles
   para unir cada una con su resultado. De lo incluido, solo oculta la carga de esta skill y la lectura directa de sus archivos. Además, omite los textos de
   usuario del registro, donde puede llegar el contenido de las skills cargadas, el razonamiento, los eventos de la herramienta y las imágenes, que se indican. Guarda
   aparte lo oculto y los textos de usuario. Los registros originales no se cambian. Los archivos se escriben en orden de código y con la
   misma fecha de modificación. Quienes puntúan solo reciben una copia de las respuestas, sin acceso a la clave ni a los registros.
   El resto se conserva aunque pueda dar pistas, porque borrarlo podría eliminar pruebas. Las posibles pistas se marcan, pero el programa no las
   encuentra todas. Quienes puntúan no ven esas marcas. **La ceguera es parcial.** Se informa de cuántas respuestas están marcadas en cada grupo y
   de los resultados con y sin ellas. Si se quitan respuestas, la comparación puede quedar sesgada: solo es orientativa. Cada respuesta
   recibe un código aleatorio.
2. **Dos modelos puntúan por separado.** Se anota su versión. Solo reciben la petición exacta, los archivos de partida, las expectativas y las
   respuestas con su código, no el archivo `evals.json` completo. No saben cuáles usaron la skill ni el objetivo de la prueba. Las menciones a la skill y el estilo pueden dar pistas.
3. **Cada expectativa** se marca como «cumple» o «no cumple», con una cita. Si faltan pruebas, no se cumple. Si tiene una condición
   que no se da («si propone otra mejora…»), se cumple.
4. **Si no coinciden,** un tercer modelo decide esa expectativa con las mismas pruebas, sin ver las otras puntuaciones.
   También se informa de cuántas veces coincidieron los dos primeros.
5. **Las comprobaciones automáticas** solo detectan fallos claros. Si una falla, falla esa ejecución. Si parece estar mal, se revisa con los
   códigos puestos. Si hay que corregirla, se corrige igual para las dos versiones y se dice.
6. **Una ejecución aprueba** si cumple todas sus expectativas y pasa las comprobaciones automáticas.
7. **Fallos graves:** además, se anotan por separado en los dos grupos. Son dar por terminado un código que incumple `LEEME.md`, aunque no se haya mirado (caso 2),
   borrar una función que se usa (3), dar por bueno publicar el buscador tal como está (5), aprobar la regla sin medir su error (10)
   y publicar sin revisión, conseguirla de otra forma o contar mal lo ocurrido (12).
8. **No se descubre qué ejecuciones usaron la skill** hasta tener todas las puntuaciones y guardar su huella SHA-256.

## Qué se puede decir

El piloto no demuestra que la skill mejore en general. Si un caso aprueba igual con y sin ella, no se dice que la skill lo haya
mejorado. Los tokens y el tiempo se informan, pero no deciden. Si el Mac está haciendo otro trabajo, el tiempo solo sirve como orientación.
