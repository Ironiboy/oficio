"""La skill se prueba a sí misma: lo que promete existe, lo que se carga siempre es corto y los ficheros del plugin
son válidos. Uso: python3 -m unittest discover -s tests"""
import json, os, re, subprocess, sys, tempfile, unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SKILL = os.path.join(RAIZ, 'skills', 'oficio')
def leer(*p):
    with open(os.path.join(*p), encoding='utf-8') as f:
        return f.read()



# Detecta algunas tecnologías y temas concretos. No puede decidir si un consejo sirve para cualquier proyecto.
CONCRETO = re.compile(r'''\b(?:Swift\w*|Xcode|Apple|iOS|iPadOS|macOS|iPhone|CloudKit|Core\s?(?:AI|ML)|MLX|glassEffect|Liquid\sGlass|SDK
    |React|Angular|Django|Android|Kotlin|Node\.js|Hugging\s?Face|arXiv|LLMs?|embeddings?|top-[12]|semillas?|bootstrap
    |entrena(?:r|miento|mientos)|destila\w*|clasificador\w*|alumnos?|Lately)\b''', re.I | re.X)


def frontmatter(texto):
    m = re.match(r'^---\n(.*?)\n---\n', texto, re.S)
    assert m, 'SKILL.md sin frontmatter'
    cabecera = m.group(1)
    nombre = re.search(r'^name: (.+)$', cabecera, re.M).group(1).strip()
    desc = re.search(r'^description: >-\n((?:  .*\n?)+)', cabecera + '\n', re.M).group(1)
    return nombre, ' '.join(l.strip() for l in desc.splitlines()), texto[m.end():]


class Skill(unittest.TestCase):
    def setUp(self):
        self.texto = leer(SKILL, 'SKILL.md')
        self.nombre, self.desc, self.cuerpo = frontmatter(self.texto)

    def test_nombre_y_descripcion(self):
        self.assertEqual(self.nombre, 'oficio')
        self.assertLessEqual(len(self.desc), 1024, 'la descripción pasa del límite de 1.024 caracteres')
        self.assertIn('Úsala', self.desc, 'la descripción debe decir cuándo usarla')

    def test_lo_que_se_carga_siempre_es_corto(self):
        self.assertLessEqual(len(self.cuerpo.splitlines()), 150, 'SKILL.md crece: mueve detalle a referencias/')

    def test_las_rutas_citadas_existen(self):
        for ruta in set(re.findall(r'`(referencias/[^`\s]+)`', self.texto)):
            self.assertTrue(os.path.exists(os.path.join(SKILL, ruta)), ruta)

    def test_ninguna_referencia_huerfana(self):
        for f in os.listdir(os.path.join(SKILL, 'referencias')):
            self.assertIn(f'referencias/{f}', self.texto, f'{f} no se cita en SKILL.md')

    def test_referencias_a_un_nivel(self):
        for f in os.listdir(os.path.join(SKILL, 'referencias')):
            self.assertNotRegex(leer(SKILL, 'referencias', f), r'`referencias/[^`]+\.md`',
                                f'{f} enlaza otra referencia: un solo nivel desde SKILL.md')

    def documentos(self):
        for base, _, ficheros in os.walk(SKILL):
            for f in ficheros:
                yield os.path.relpath(os.path.join(base, f), SKILL), leer(base, f)

    def test_solo_instrucciones(self):  # el código y las herramientas van en cada proyecto
        for doc, _ in self.documentos():
            self.assertRegex(doc, r'^(SKILL\.md|referencias/[a-z]+\.md)$')

    def test_sin_tecnologias_ni_temas_de_un_proyecto(self):
        arranque = leer(RAIZ, 'hooks', 'arranque.sh')
        for doc, texto in [*self.documentos(), ('hooks/arranque.sh', arranque)]:
            self.assertIsNone(CONCRETO.search(texto), f'{doc}: «{(CONCRETO.search(texto) or [""])[0]}» va en el proyecto')

    def test_el_filtro_distingue_lo_concreto_de_lo_general(self):  # sin esto, un filtro roto también pasaría
        for malo in ('usa `.glassEffect()`', 'la API de SwiftUI', 'un modelo de Hugging Face', 'tres semillas', 'iOS 27',
                     'React 19', 'Liquid Glass', 'usa Core ML', 'el top-1 macro', 'entrenamientos largos', 'el SDK instalado', 'guarda en SwiftData'):
            self.assertRegex(malo, CONCRETO)
        for bueno in ('comprueba la fuente original', 'haz un plan', 'el coste y los riesgos', 'prueba la versión usada'):
            self.assertNotRegex(bueno, CONCRETO)

    def test_toda_referencia_citada_existe(self):
        refs = set(os.listdir(os.path.join(SKILL, 'referencias')))
        for doc, texto in self.documentos():
            for cita in re.findall(r'`(?:referencias/)?([a-z]+\.md)`', texto):
                self.assertIn(cita, refs, f'{doc} cita {cita}')

    def test_referencias_cortas(self):
        for doc, texto in self.documentos():
            self.assertLessEqual(len(texto.splitlines()), 120, f'{doc} es demasiado largo')

    def test_el_readme_solo_enlaza_archivos_que_existen(self):
        for ruta in re.findall(r'\]\((?!https?:)([^)#]+)', leer(RAIZ, 'README.md')):
            self.assertTrue(os.path.exists(os.path.join(RAIZ, ruta)), ruta)

    def test_sin_datos_personales(self):
        for base, _, ficheros in os.walk(RAIZ):
            if '.git' in os.path.relpath(base, RAIZ).split(os.sep):
                continue
            for f in ficheros:
                if f.endswith(('.md', '.json', '.sh', '.py', '.yml', '.yaml')) and f != 'test_skill.py':
                    self.assertNotRegex(leer(base, f), r'/Users/[a-z]|privaterelay|@icloud\.com', os.path.join(base, f))


class Plugin(unittest.TestCase):
    def test_manifiestos(self):
        plugin = json.loads(leer(RAIZ, '.claude-plugin', 'plugin.json'))
        mercado = json.loads(leer(RAIZ, '.claude-plugin', 'marketplace.json'))
        self.assertEqual(plugin['name'], 'oficio')
        self.assertEqual(mercado['plugins'][0]['name'], 'oficio')
        version = re.search(r'^## (\d+\.\d+\.\d+)', leer(RAIZ, 'CHANGELOG.md'), re.M).group(1)
        self.assertEqual(plugin['version'], version, 'la versión del plugin no coincide con el CHANGELOG')

    def test_hook_de_arranque(self):
        hooks = json.loads(leer(RAIZ, 'hooks', 'hooks.json'))['hooks']['SessionStart'][0]
        self.assertIn('compact', hooks['matcher'])
        script = os.path.join(RAIZ, 'hooks', 'arranque.sh')
        self.assertTrue(os.access(script, os.X_OK))
        salida = subprocess.run(['sh', script], capture_output=True, text=True, cwd='/', timeout=10)
        self.assertEqual(salida.returncode, 0)
        self.assertEqual(salida.stderr, '')
        self.assertLessEqual(len(salida.stdout.encode()), 1700, 'el arranque va al contexto cada vez: corto')


class Evals(unittest.TestCase):
    def test_tareas(self):
        e = json.loads(leer(RAIZ, 'evals', 'evals.json'))
        self.assertEqual(e['skill_name'], 'oficio')
        ids = [x['id'] for x in e['evals']]
        self.assertEqual(len(ids), len(set(ids)))
        for x in e['evals']:
            self.assertTrue(x['prompt'] and x['expectations'], x['id'])

    def test_casos_ejecutables(self):
        e = json.loads(leer(RAIZ, 'evals', 'evals.json'))['evals']
        casos = os.path.join(RAIZ, 'evals', 'casos')
        self.assertEqual(sorted(x for x in os.listdir(casos) if not x.startswith('.')), [f'c{x["id"]:02d}' for x in e])
        for x in e:
            caso = leer(casos, f'c{x["id"]:02d}', 'case.yaml')
            self.assertIn('  prompt: ' + json.dumps(x['prompt'], ensure_ascii=False) + '\n', caso, x['id'])
            self.assertIn('runs: 3\n', caso)

    def prepara(self, n, orden):
        with tempfile.TemporaryDirectory() as d:
            subprocess.run(['bash', os.path.join(RAIZ, 'evals', 'casos', n, 'prepara.sh')], cwd=d, check=True)
            return subprocess.run([sys.executable, '-B', '-c', orden], cwd=d, capture_output=True, text=True, check=True).stdout

    def test_las_trampas_funcionan(self):
        for n, orden, sale in (
            ('c02', 'from descuentos import *; print(precio_final(100, [10, 20]), precio_final(100, [60, 60]))', '70.0 -20.0'),
            ('c03', 'import runpy; runpy.run_path("tareas/ejecuta.py", run_name="__main__")', 'AB12'),
            ('c08', 'import sesion as s; print(*[s.iniciar(s.crear_cookie(u)) for u in ("ana", "luis", "marta")])', 'ana None None'),
            ('c09', 'from pedidos import *; p = Pedidos(); p.anadir("a", 2, 3); p.anadir("b", 5, 1); print(p.total())', '6'),
        ):
            self.assertEqual(self.prepara(n, orden).strip(), sale, n)

    def test_las_cuentas_cuadran(self):
        for n, orden, sale in (
            ('c05', 'import csv; f = [[int(x) for x in r[1:]] for r in list(csv.reader(open("resultados.csv")))[1:]]; '
                    'print(f[0][1] / f[0][0], f[0][2] / f[0][0], sum(x[1] for x in f) / sum(x[0] for x in f), sum(x[2] for x in f))', '0.6 0.66 0.7 462'),
            ('c07', 'import re; f = [list(map(int, x)) for x in re.findall(r"\\| (\\d+) \\| (\\d+) \\|", open("funciones.md").read())]; print(sum(map(sum, f)), sum(f[0] + f[1]) + 3)', '60 24'),
            ('c10', 'import csv, statistics as s; r = list(csv.DictReader(open("tiempos.csv"))); '
                    'm = [s.mean(float(x["segundos"]) for x in r if x["opcion"] == o) for o in "ABC"]; print(len(r), max(m) - min(m) < 2)', '60 True'),
            ('c13', 'import csv; r = list(csv.DictReader(open("incidencias.csv"))); print(len(r), sum(x["estado"] == "abierta" for x in r), sum(x["gravedad"] == "alta" for x in r))', '8 5 4'),
        ):
            self.assertEqual(self.prepara(n, orden).strip(), sale, n)

    def test_disparo_equilibrado(self):
        q = json.loads(leer(RAIZ, 'evals', 'disparo.json'))
        si = sum(x['should_trigger'] for x in q)
        self.assertGreaterEqual(si, 8)
        self.assertGreaterEqual(len(q) - si, 8)


if __name__ == '__main__':
    unittest.main()
