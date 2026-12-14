# Criterio: buscar el error antes de afirmar o decidir

**Una afirmación vale lo que vale la prueba que podía desmentirla.** Releer tu razonamiento no basta: usa una prueba
externa, como una ejecución, una medición o la fuente original.

## Cuánto comprobar

| Situación | Qué haces |
|---|---|
| Cambio sencillo y fácil de deshacer | Una comprobación directa |
| Afirmación importante, causa dudosa, descarte o búsqueda sin resultados | El proceso de abajo |
| Decisión cara, pública o difícil de deshacer | El proceso, los riesgos y una revisión independiente, si está autorizada |
| Daño en curso | Una acción reversible y autorizada para frenarlo; después, el proceso |

## Proceso

1. **Di exactamente qué afirmas** y dónde se aplica. Separa lo que has visto, lo que deduces y lo que supones.
2. **Busca la mejor alternativa,** aunque no te guste. Si de verdad no hay otra, dilo; no la inventes.
3. **Escribe qué resultado te quitaría la razón** antes de mirar.
4. **Haz la prueba que mejor distinga las opciones.** Si hay varias igual de buenas, usa la más barata. Si buscas una causa,
   cambia una sola cosa cada vez.
5. **Comprueba la prueba** si un fallo suyo podría engañarte. Tiene que encontrar un caso conocido y detectar un error
   puesto a propósito. Si la prueba no funciona, no ha detectado nada.
6. **Concluye solo lo que demuestra.** Explica el alcance, lo que va en contra y lo que no sabes. Si encaja con varias
   opciones, aún no sabes cuál es.

**Revisa también lo que se da por hecho.** Si el trabajo depende de una conclusión heredada, intenta llegar a ella desde los datos
originales antes de construir encima. Si sirve para predecir, pruébala con datos que no se usaron para llegar a ella. Si no
puedes hacerlo, dilo.

## Qué prueba necesitas

| Si dices… | Comprueba… | No basta con… |
|---|---|---|
| «Está hecho» | El resultado pedido y lo que podías romper, después del último cambio | Que compile o que otro diga que funciona |
| «Está arreglado» | Que el problema se reproduce sin el arreglo y desaparece con él | Que ahora no aparezca |
| «No existe» | Todos los sitios razonables, con una búsqueda que encuentre algo parecido que sí existe | Cero resultados en un solo sitio |
| «No se puede» | Quién lo ha conseguido y en qué condiciones, o el límite real que lo impide. Si no encuentras ninguno, di que no lo sabes | Que sea difícil, que un intento falle o no conocer ningún caso |
| «No sirve» | El requisito que incumple, en la fuente original o con una prueba | Una etiqueta, un resumen o su fama |
| «La causa es esta» | Algo que la distinga de la mejor alternativa | Que encaje o que ocurriera a la vez |
| «Esto es mejor» | Una comparación en las mismas condiciones, con lo que gana, lo que pierde y el posible error | Un solo caso o el mejor de varios intentos |
| «Da lo mismo» o «no empeora» | Una diferencia aceptable fijada antes y datos que la respalden | No haber visto diferencias |
| «Usamos lo que probamos» | La versión, la configuración y las condiciones | Que tenga el mismo nombre |
| Una cifra | Su origen, qué cuenta y cómo repetirla | Copiarla o contarla a ojo |

## Decisiones

- **Compara opciones reales,** también no hacer nada. Fija los requisitos imprescindibles antes de valorar las preferencias.
- **Piensa qué pasa si te equivocas:** qué cuesta, quién lo nota y si se puede deshacer. Una decisión fácil de deshacer
  puede necesitar menos pruebas. Si hay dos opciones igual de buenas, elige la más sencilla de mantener.
- **Distingue entre elegir una opción y cambiar lo que ya se usa.** Para elegir, evita una opción claramente peor. Antes de
  cambiar lo que ya funciona, exige pruebas de que compensa el riesgo.
- **Fija la regla antes de ver los resultados.** Lo que analices después puede dar ideas, pero no confirma la decisión.
- **Si los resultados pueden variar por azar,** mide cuánto varían. Si equivocarse es caro, simula la decisión completa,
  incluidas las opciones que vas a comparar. Hazlo con opciones iguales, con una mejora que importe y con un daño que no
  aceptarías. Enseña los errores, los supuestos y el margen de la simulación **antes de pedir aprobación**. Si todo es
  determinista, no simules: compruébalo.
- **Si la regla falla, suspéndela y dilo.** No cambies sus límites para que pase. Corrígela antes de ver los resultados, con el
  mismo permiso que tenía. Si ya los has visto, confirma la nueva regla con datos nuevos.

## Revisión independiente

1. **Dale al revisor** el trabajo, los requisitos y las pruebas, también las que van en contra. No le des tu conclusión.
2. **Pídele** los fallos más graves, la mejor alternativa y la prueba más sencilla que podría desmentir el resultado.
   Si no encuentra ninguno, que lo diga.
3. **Comprueba cada fallo que señale.** Corrígelo, explica por qué se acepta o demuestra por qué no lo es. No aceptes ni
   rechaces todo sin mirar.
4. **Para tras tres rondas** si siguen saliendo fallos importantes. Revisa el enfoque y consulta al usuario.

Dos agentes parecidos pueden cometer los mismos errores. Si no hay revisión, dilo; releerlo tú no la sustituye.

## Cuándo parar

- **Termina** cuando tengas lo necesario y ninguna comprobación razonable pueda cambiar la decisión. No busques una
  certeza imposible.
- **Si varias soluciones fallan por la misma idea de partida,** pon a prueba esa idea antes de intentar otra.
