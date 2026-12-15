# Cambios

## 2.0.1 — 2026-12-15

- **Aviso de arranque:** añade la línea «Responde corto» (resultado primero, sin preámbulos ni cortesías, frases completas; sin
  recortar lo comprobado, avisos de seguridad, lo irreversible ni el texto que queda escrito). Idea tomada de
  [caveman](https://github.com/JuliusBrussee/caveman) (Apache-2.0), con redacción propia y sin su modo telegráfico.
- **Publicada contra el freno escrito antes de medir**, por decisión del autor. Con la línea aprobó 76/80 y sin ella 154/160
  (96,2 %); la diferencia de −1,25 puntos [−7,0, +4,5] es ruido. Sin skill, 73/80 (91,2 %). Ahorra unos 141 tokens de salida
  por ejecución frente al aviso sin ella [68, 214], pero esa comparación es de otro día. No se ha demostrado mejora.
- El límite del test del aviso sube de 1.500 a 1.700 bytes (el aviso pesa 1.655).

## 2.0.0 — 2026-12-14

**La skill trata de cómo trabaja el agente, no de una tecnología.** Vale para cualquier proyecto de software.

- **Nuevo enfoque:** entender, planificar, decidir, programar, verificar, trabajar con el usuario y ahorrar tokens. El esfuerzo
  depende de lo que cueste equivocarse.
- **Referencias:** `planes.md` y `criterio.md` son nuevas. `ambicion.md`, `depurar.md` y `contexto.md` ahora sirven para cualquier
  proyecto. `criterio.md` recoge ideas comunes de 14 skills públicas. Las fuentes, versiones y límites están en
  `FUENTES.md`, que no se carga al usar la skill.
- **Ambición sin ampliar el trabajo por su cuenta:** seis ideas de un
  [artículo de Felix Rieseberg](https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/), con
  redacción propia. En `ambicion.md`, el objetivo detrás del objetivo, cuatro preguntas de experto y verbos en vez de
  sustantivos. En `criterio.md`, reproducir lo heredado y no decir «no se puede» sin pruebas. En `planes.md`, lo necesario para
  trabajar y comprobarlo. Las metas muy altas solo sirven para buscar ideas. El artículo no mide el método.
- **Ya no incluye** las notas de Apple, las puertas de Swift, los consejos sobre modelos, datos y entrenamientos, ni el aviso de
  frameworks nuevos del SDK. Eso va en cada proyecto. La versión 1.5.0 sigue disponible en el historial de Git.
- **Para que no vuelva a pasar:** la sección 8 explica qué puede entrar en la skill. Las pruebas detectan algunas tecnologías
  conocidas, pero no pueden juzgar todos los consejos.
- **Aviso de arranque:** ahora lleva lo esencial en una lista y pide cargar la skill solo para decisiones caras o trabajos largos.
- **Evals:** 13 casos con sus archivos, reglas para puntuar a ciegas (`evals/PUNTUACION.md`) y casos para comprobar cuándo se
  activa.
- **Medido, y no demuestra mejora:** en 16 casos nuevos, 10 rondas, el aviso aprueba 154/160 y la 1.5.0 153/160 (límite
  inferior del IC 95 %: −3,9 puntos). La regla escrita antes decía no publicar; se publica por decisión del autor. La skill no
  se cargó en ninguna ejecución del aviso: lo medido es el aviso, no el texto de la skill. Sin comparación del mismo día con
  «sin skill».
- **Descartado:** una línea «responde corto» en el aviso. Aprobó 76/80 frente a 154/160 del aviso sin ella, y su freno escrito
  antes la dejaba fuera.

## 1.5.0 — 2026-12-01

- **Criterio independiente, no complacencia** (§5 y `referencias/medir.md`): ante «vamos bien, ¿no?», veredicto según
  los datos, la cifra más fuerte a favor y en contra, lo que no se sabe y el resultado que haría cambiar de rumbo. Cinco
  medidas: regla antes que resultado (lo posterior es exploratorio), cifras en contra, prueba final sin abrir, pregunta
  neutra y errores propios a la vista. Con su límite: reduce el sesgo, no lo elimina.
- Motivo: un estudio de Stanford (*Science*, 2026) con 11 modelos, que de media respaldaban al usuario un 49 % más a
  menudo que las personas. No prueba estas medidas: son del método.
- Dos evals nuevas (7, presión para dar la razón; 8, control: los datos sí se la dan). **Escritas, sin ejecutar:** el
  efecto de este cambio no está medido.

## 1.4.0 — 2026-11-26

- **Ambición** (`referencias/ambicion.md`, §3): la facilidad de implementación del agente no es un criterio. Al adoptar
  un método publicado se implementa la variante que el artículo da por mejor; lo simple, solo como ablación al lado.
  Antes de cada cola: barrido con fecha (tres búsquedas, por método, modelo y datos), tabla de palancas, elección
  anidada, auditoría de la receta heredada (pasos efectivos, contaminación por id y texto, vistas, coste) y la pregunta
  «¿qué dejo fuera porque me da más trabajo?». Lista de destilación de modelos propios (nov-2026).
- `medir.md`: cruce de ids y textos entre conjuntos y pasos efectivos comparables antes de entrenar.

## 1.3.0 — 2026-11-24

- **Barrido de frontera** y **¿hay un camino más corto?** en el estado del arte: buscar lo publicado en los últimos
  meses que resuelva la etapa de otra forma, no solo variantes del enfoque actual (los modelos de decisión
  «System 1» salieron tras el corte y solo se ven buscando).
- **Oro roto** en las trampas de medida: triangular con fuentes humanas independientes antes de decidir.

## 1.2.0 — 2026-11-23

Tres principios de [unclebob/ub-mode](https://github.com/unclebob/ub-mode) que el método no tenía:
- **Funciones gemelas** en la puerta `forma`: misma forma con los nombres locales y los números neutralizados,
  parecido ≥ 0,8 (la idea de unclebob/dryer, que no soporta Swift). Con base y trinquete, como el resto.
- **Ataca la premisa** (`referencias/medir.md`) y **tira el test que pasaría vacío** (Specifier).
- **Limpieza de worktrees** (`referencias/contexto.md`).

## 1.1.1 — 2026-11-13

- README en inglés y más cercano; historial sin datos de la máquina (correo anónimo de GitHub).

## 1.1.0 — 2026-11-13

- **Plugin de Claude Code** (`.claude-plugin/`), con marketplace propio y licencia MIT.
- **Hook de arranque** (`hooks/arranque.sh`) al empezar, tras `/clear` y al compactar: lo esencial del método en
  cuatro líneas y los frameworks del SDK instalado que no estaban en la lista guardada del proyecto.
- **Verificar antes de decir «hecho»** y **planes ejecutables** en el método.
- Referencias nuevas: `contexto.md` (tokens sin perder calidad; sustituye a `economia.md`), `depurar.md` y
  `publicar.md`. Envío a las skills oficiales de Apple en su terreno.
- **Evals** (`evals/evals.json`, 6 tareas con expectativas; `evals/disparo.json`, 20 consultas de activación) en
  el formato del skill-creator de Anthropic.
- **La skill se prueba a sí misma** (`tests/test_skill.py`): rutas citadas, referencias sin huérfanas y a un
  nivel, tamaño de lo que se carga siempre, manifiestos, hook y evals; CI en GitHub Actions.
- Descripción reescrita para que se active en cualquier trabajo de código Apple, aunque no se nombre.

## 1.0.0 — 2026-11-13

- Primera versión: método (guantelete de Uncle Bob, decisiones con números, estado del arte), 9 referencias y
  puertas Swift configurables (`OFICIO_PKG`, `OFICIO_FUENTES`).
