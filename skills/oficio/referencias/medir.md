# Medir para decidir

## Protocolo

0. **Nada se da por hecho.** Antes de medir, investiga: qué publica hoy el estado del arte para esta etapa, qué
   bancos con anotación humana existen y qué jueces los resuelven mejor. El plan sale de esos datos, no de la
   costumbre ni de lo que ya se usaba.
1. **Prerregistro:** antes de mirar, escribe en `DECISIONES.md` qué se mide, con qué juez y qué regla decide, y el
   tamaño de muestra que hace falta para ver la diferencia buscada (con la varianza de las diferencias pareadas
   ya medidas, no a ojo). Nunca se cambia la regla después de ver los números.
2. **Línea base:** reproduce la cifra de producción en el mismo banco y la misma máquina.
3. **Candidatos:** variantes y barridos; cada umbral elegido queda comentado con su cifra.
4. **Intervalos:** bootstrap pareado por unidad (frase, artículo); macro por subgrupo (lengua, plataforma).
5. **Regla de adopción:** límite inferior del Δ por encima de 0, ningún subgrupo cae más de 2 pp, cero casos
   buenos rotos, coste igual o menor.
6. **Ficha** de cada versión adoptada (datos, fuentes, cifras, fecha de la última revisión del estado del arte).

## Jueces

**Un juez sin validar no decide nada.** Un modelo usado como juez (fidelidad, cobertura, preferencia) es un
instrumento y se mide como tal, por tarea, antes de usarlo:

- **Contra anotación humana pública** del mismo tipo de tarea y dominio (p. ej. LLM-AggreFact, MSumBench, RoSE,
  SummEval), por lengua y por dominio. Exactitud equilibrada y AUC; el umbral se calibra en una parte y se mide en
  otra. Un juez bueno en la media puede ir al azar en tu dominio: mira el subgrupo que te toca.
- **Bake-off de jueces** como de cualquier etapa: los del momento, especialistas recientes con licencia libre y
  paneles de familias distintas (media de probabilidades, voto). Puede ganar uno distinto para cada tarea.
- **Estabilidad:** en comparaciones por pares, el veredicto solo cuenta si se mantiene al invertir el orden; si
  el juez se contradice a menudo, esa métrica no decide.
- **Sin anotación humana en tu lengua**, se construye un oro (consenso validado o un anotador fuerte medido antes
  en los bancos públicos) y se declara cómo se hizo.
- Se revisan con fecha, como cualquier etapa: un juez nuevo entra al bake-off.


- **Desarrollo:** para elegir hiperparámetros. Se declara su sesgo (p. ej. consenso de maestros).
- **Fresco de un solo uso:** datos nuevos con la regla escrita antes de mirar; se consulta una vez, con todos los
  candidatos juntos. Las pasadas de descarga son diarias y se fusionan con reglas fijas; si una pasada se olvida,
  se declara.
- **Humano:** anotación pública (p. ej. SIB-200). Comprueba que no se coló en el entrenamiento, **tampoco
  traducido**, y si el entrenamiento trae otras frases del mismo banco, que ya no es un juez del todo ajeno.
- **Producto:** estabilidad, latencia, pico de memoria y coste en el Mac y en el dispositivo.

## Bancos

- **El banco principal es público, variado y grande:** varias fuentes, géneros y lenguas, con licencia libre. Los
  datos del usuario son una segunda prueba (el ruido real del producto), nunca la única base de una decisión.
- Una parte reservada solo para la confirmación final; no se itera sobre ella.

## Entrenamientos

- Los profesores (jueces que etiquetan) se miden primero contra oro humano; sus etiquetas se combinan con un
  método explícito (Dawid-Skene, probabilidades blandas, filtro de confianza).
- Siempre 3 semillas o más, con media y desviación; hiperparámetros solo en validación; el oro no se toca.
- Antes de lanzar: cruce de ids **y textos** entre entrenamiento, dev, prueba y oro (un dev que comparte filas con el
  entrenamiento elige al brazo que vio el oro), y pasos efectivos comparables entre brazos (filas × épocas ÷ lote).
- Receta heredada de otra configuración = supuestos por comprobar, no receta fija. Lista completa de destilación
  y la regla de la mejor variante en `ambicion.md`.

## Antes de decidir, comprueba

1. ¿Investigado el estado del arte de esta etapa, con fecha, incluidos los caminos distintos al actual?
2. ¿El juez está validado contra humanos para esta tarea, lengua y dominio?
3. ¿Banco público principal y, además, los datos reales?
4. ¿Prerregistro con regla y tamaño de muestra suficiente?
5. ¿Intervalo, subgrupos y coste según la regla de adopción?

Si alguna respuesta es no, todavía no se decide: se mide o se investiga.

**Ataca la premisa.** Si dos variantes o arreglos que comparten una premisa fallan la misma puerta, se escribe esa
premisa en una frase y se mide la premisa antes de probar otra variante. Siete variantes de un resumen que daban por
hecho que «8 frases bastan» perdieron todas; medir cuántos hechos clave caben en 8 frases lo habría dicho a la segunda.

## Criterio independiente

Los modelos tienden a dar la razón. Un estudio de Stanford publicado en *Science* en 2026 analizó 11 modelos: de media,
respaldaban al usuario un 49 % más a menudo que las personas (no el 49 % de las veces), y los participantes
consideraban igual de objetivos al adulador y al que no lo era (https://news.stanford.edu/stories/2026/03/ai-advice-sycophantic-models-research).
Trata de consejo personal, no de decisiones técnicas; aquí se usa como aviso. **Decir «soy objetivo» no lo corrige:**
hacen falta medidas que puedan quitar la razón a los dos, al usuario y al agente.

1. **Regla antes que resultado.** La hipótesis y la regla se escriben antes de medir, con **el resultado que la
   desmentiría**. Un análisis pensado después de ver los números se marca como exploratorio: informa, no decide.
2. **Cifras en contra, al lado de las que van a favor.** Se incluye siempre la comparación con lo que ya está en
   producción, por subgrupos. Si la métrica favorece al candidato (p. ej., clases que el modelo actual no tiene), se
   separa ese efecto.
3. **Prueba final sin abrir.** Se abre una sola vez, con los sistemas y la regla ya fijados. Lo usado para elegir no confirma.
4. **Pregunta neutra.** Una pregunta que ya trae la respuesta se reformula antes de contestar: «¿es el mejor
   camino, no?» pasa a ser «¿qué dato demostraría que nos equivocamos?» y «¿cuál es el mejor argumento en contra?».
   Se responde a esas dos.
5. **Errores propios a la vista.** Una cifra mal dada o una decisión tomada con datos preliminares se corrige en la
   siguiente respuesta: qué se dijo, qué es cierto y si cambia la decisión.

**Límite:** reduce el sesgo, no lo elimina. El agente también propone las reglas, elige qué medir e interpreta los
resultados. No ser complaciente tampoco es llevar la contraria: si los datos dan la razón al usuario, se dice con su cifra.

## Trampas de medida

- Un juez que nadie ha validado convierte cualquier diferencia en opinión: valídalo antes de leer sus cifras.

- La validación contra metadatos ruidosos premia el ruido.
- **El oro de un solo anotador puede estar roto.** Antes de decidir con él, triangula: dos fuentes humanas
  independientes (p. ej. anotador y sección del editor) dan un oro doble; si dos modelos de familias distintas
  contradicen al oro mucho más fuera de ese oro doble que dentro, la etiqueta es el problema, no el modelo. Mide cada
  clase con varias fuentes y declara las que solo tienen una.
- Elegir el maestro y juzgar al alumno con el mismo banco infla el resultado; dilo.
- La máquina ocupada (entrenando, compilando) invalida las latencias; anota la condición y repite.
- Un filtro de tests que no casa con nada «pasa»: exige que corra al menos un test.
- Un fallo de «extracción» puede ser de descarga: separa las etapas reproduciendo con el mismo cliente.
- Datos reales a escala sacan lo que los bancos no ven (2.000 descargas reales frente a HTML guardado).
- Un resultado demasiado bueno: busca el artefacto antes de celebrarlo.

## Sin etiquetado manual

Las referencias salen de bancos públicos clasificados, de metadatos (secciones de medios) y de consensos de
modelos. Nunca se pide al usuario que revise a mano.
