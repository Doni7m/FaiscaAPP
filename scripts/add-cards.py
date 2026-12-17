"""Valida um lote de cards, junta ao seed, regenera supabase/seed.sql e aplica no Supabase.

Uso:  python -I scripts/add-cards.py caminho/do/lote.json
      python -I scripts/add-cards.py caminho/do/lote.json --sem-banco   (só valida e grava o seed)

Lê SUPABASE_DB_URL do .env (nunca imprime a senha). O psql pode ser indicado pela variável PSQL;
o padrão é o PostgreSQL 18 instalado no Windows.
"""
import collections, json, os, subprocess, sys
from urllib.parse import urlparse, unquote

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SEED = os.path.join(ROOT, "supabase", "seed", "ideas.seed.json")
KEYS = ["id", "card_type", "title", "body", "practice", "explanation", "example", "question",
        "original_excerpt", "reference", "topics", "thread_key", "thread_order", "source", "status"]
TOPICS = {"filosofia", "estoicismo", "psicologia", "historia", "ciencia", "mecanica", "carros-e-motores",
          "dinheiro", "negocios", "comunicacao", "habitos", "fe-e-espiritualidade", "saude-do-corpo",
          "natureza", "tecnologia", "arte", "linguas", "curiosidades-do-dia-a-dia"}
KEYS_WITH_IMAGE = KEYS[:-1] + ["image", "status"]
IMAGE_PREFIX = "/cards/"
FREE_LICENSES = ("Domínio público", "CC0", "CC BY")
KINDS = {"artigo", "livro", "guia", "documento", "relatorio", "enciclopedia", "carta", "dicionario", "ensaio", "poema"}

batch = json.load(open(sys.argv[1], encoding="utf8"))
seed = json.load(open(SEED, encoding="utf8"))
ids = {i["id"] for i in seed}
threads = {i["thread_key"] for i in seed}
problems = []
for i in batch:
    if list(i) not in (KEYS, KEYS_WITH_IMAGE): problems.append((i.get("id"), "campos fora da ordem ou faltando", list(i)))
    img = i.get("image")
    if img is not None:
        if set(img) - {"url", "alt", "credit", "license", "page", "width", "height"}: problems.append((i["id"], "imagem com campos extras"))
        if img.get("url") != f"{IMAGE_PREFIX}{i['id']}.webp": problems.append((i["id"], "imagem deve ser /cards/<id>.webp"))
        elif not os.path.exists(os.path.join(ROOT, "public", "cards", f"{i['id']}.webp")): problems.append((i["id"], "arquivo da imagem não existe em public/cards"))
        if not str(img.get("page", "")).startswith("https://commons.wikimedia.org/wiki/File:"): problems.append((i["id"], "imagem sem página no Commons"))
        if not str(img.get("license", "")).startswith(FREE_LICENSES): problems.append((i["id"], "licença da imagem", img.get("license")))
        if not img.get("alt") or not img.get("credit"): problems.append((i["id"], "imagem sem descrição ou crédito"))
    if i["id"] in ids: problems.append((i["id"], "id repetido"))
    if i["thread_key"] in threads: problems.append((i["id"], "fio já existe", i["thread_key"]))
    if i["card_type"] not in ("ideia", "curiosidade", "pergunta"): problems.append((i["id"], "tipo"))
    if i["card_type"] == "pergunta" and not i["question"]: problems.append((i["id"], "pergunta sem question"))
    if not set(i["topics"]) <= TOPICS: problems.append((i["id"], "tema", set(i["topics"]) - TOPICS))
    if i["source"]["kind"] not in KINDS: problems.append((i["id"], "kind da fonte", i["source"]["kind"]))
    if i["original_excerpt"] and not i["source"]["public_domain"]: problems.append((i["id"], "trecho sem domínio público"))
    if i["status"] != "rascunho": problems.append((i["id"], "status deve ser rascunho"))
    words = len(i["explanation"].split())
    if words < 110: problems.append((i["id"], f"explicação curta ({words} palavras)"))
    if i["explanation"].count("\n\n") != 2: problems.append((i["id"], "explicação deve ter 3 parágrafos"))
    for k in ("title", "body", "practice", "explanation", "example", "reference"):
        if not i[k]: problems.append((i["id"], f"{k} vazio"))
by_thread = collections.defaultdict(list)
for i in batch: by_thread[i["thread_key"]].append(i["thread_order"])
for t, orders in by_thread.items():
    if sorted(orders) != [1, 2, 3]: problems.append((t, "ordem do fio", orders))
if len({i["id"] for i in batch}) != len(batch): problems.append(("lote", "ids repetidos no lote"))
if problems:
    for p in problems: print("ERRO:", p)
    sys.exit(1)

seed += batch
json.dump(seed, open(SEED, "w", encoding="utf8"), ensure_ascii=False, indent=2)
print(f"seed: {len(seed)} cards, {len({i['thread_key'] for i in seed})} fios")
subprocess.run(["node", "scripts/build-seed-sql.mjs"], cwd=ROOT, check=True)
if "--sem-banco" in sys.argv:
    sys.exit(0)

env_lines = open(os.path.join(ROOT, ".env"), encoding="utf8").read().splitlines()
url = urlparse(next(l.split("=", 1)[1].strip() for l in env_lines if l.startswith("SUPABASE_DB_URL=")))
env = dict(os.environ, PGPASSWORD=unquote(url.password or ""), PGCONNECT_TIMEOUT="15",
           PGSSLMODE="require", PGCLIENTENCODING="UTF8")
psql = os.environ.get("PSQL", r"C:\Program Files\PostgreSQL\18\bin\psql.exe")
base = [psql, "-h", url.hostname, "-p", str(url.port or 5432), "-U", unquote(url.username or ""),
        "-d", (url.path or "/postgres").lstrip("/") or "postgres", "-v", "ON_ERROR_STOP=1", "-q"]
p = subprocess.run(base + ["-f", os.path.join(ROOT, "supabase", "seed.sql")], env=env,
                   capture_output=True, text=True, encoding="utf8")
if p.returncode:
    print("FALHA no Supabase:", p.stderr[-500:]); sys.exit(1)
p = subprocess.run(base + ["-tAc", "select count(*) from public.ideas"], env=env,
                   capture_output=True, text=True, encoding="utf8")
print("Supabase: ideias =", p.stdout.strip())
