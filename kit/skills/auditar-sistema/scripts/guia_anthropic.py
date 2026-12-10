#!/usr/bin/env python3
"""Baja la guía oficial de Anthropic y dice si cambió desde la última vez.

Es el chequeo mecánico del eje "comparar contra la guía oficial" de auditar-sistema.

Uso:
    python3 guia_anthropic.py                  baja, compara y guarda el estado
    python3 guia_anthropic.py --dry-run        baja y compara, no escribe nada
    python3 guia_anthropic.py --marcar-revisada  anota hoy como fecha de la última revisión
    python3 guia_anthropic.py --state-dir RUTA   carpeta de estado (default: ~/.agentic-second-brain/guia-anthropic)

Qué hace:
1. Baja la versión markdown (.md) de cada página de PAGINAS. El .md da un hash estable;
   el HTML cambia en cada deploy y daría falsos "cambió".
2. Guarda cada página en <state>/paginas/<slug>.md y la anterior en <slug>.prev.md, para
   que quien audita lea el diff y no la página entera.
3. Compara el sha256 contra <state>/estado.json y lo actualiza.

Salida (stdout, JSON): {"cambio": bool, "dias_desde_ultima_revision": int|null,
"paginas": [{"slug", "url", "estado": "nueva|cambio|igual|error", "sha256"}]}

El script NO decide si el eje corre: eso lo decide el skill (a pedido, 30 días o más desde la
última revisión, o cambio: true). Solo usa la red para leer las URLs públicas de abajo.
"""
import datetime as dt
import hashlib
import json
import shutil
import sys
import urllib.request
from pathlib import Path

PAGINAS = {
    "claude-code-memory": "https://code.claude.com/docs/en/memory.md",
    "claude-code-best-practices": "https://code.claude.com/docs/en/best-practices.md",
    "claude-code-skills": "https://code.claude.com/docs/en/skills.md",
    "skills-authoring": "https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices.md",
    "prompting-best-practices": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices.md",
}


def bajar(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "auditar-sistema/1.0"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read().decode("utf-8")


def carpeta_estado(argv) -> Path:
    if "--state-dir" in argv:
        i = argv.index("--state-dir")
        if i + 1 >= len(argv):
            sys.exit("--state-dir necesita una ruta")
        return Path(argv[i + 1]).expanduser()
    return Path.home() / ".agentic-second-brain" / "guia-anthropic"


def main() -> int:
    argv = sys.argv[1:]
    dry = "--dry-run" in argv
    base = carpeta_estado(argv)
    snap = base / "paginas"
    estado = base / "estado.json"
    previo = json.loads(estado.read_text()) if estado.exists() else {"paginas": {}}
    hoy = dt.date.today()

    if "--marcar-revisada" in argv:
        base.mkdir(parents=True, exist_ok=True)
        previo["ultima_revision"] = hoy.isoformat()
        estado.write_text(json.dumps(previo, ensure_ascii=False, indent=2))
        print(json.dumps({"ultima_revision": previo["ultima_revision"]}))
        return 0

    if not dry:
        snap.mkdir(parents=True, exist_ok=True)
    salida, nuevo = [], {}
    for slug, url in PAGINAS.items():
        try:
            texto = bajar(url)
        except Exception as e:  # una página caída no frena al resto
            salida.append({"slug": slug, "url": url, "estado": "error", "detalle": str(e)})
            if slug in previo["paginas"]:
                nuevo[slug] = previo["paginas"][slug]
            continue
        sha = hashlib.sha256(texto.encode("utf-8")).hexdigest()
        anterior = previo["paginas"].get(slug)
        est = "nueva" if anterior is None else ("igual" if anterior == sha else "cambio")
        salida.append({"slug": slug, "url": url, "estado": est, "sha256": sha})
        nuevo[slug] = sha
        if not dry and est != "igual":
            actual = snap / f"{slug}.md"
            if actual.exists():
                shutil.copyfile(actual, snap / f"{slug}.prev.md")
            actual.write_text(texto, encoding="utf-8")

    ult = previo.get("ultima_revision")
    dias = (hoy - dt.date.fromisoformat(ult)).days if ult else None
    resultado = {
        "cambio": any(p["estado"] in ("nueva", "cambio") for p in salida),
        "dias_desde_ultima_revision": dias,
        "paginas": salida,
    }
    if not dry:
        estado.write_text(json.dumps(
            {"chequeado": hoy.isoformat(), "ultima_revision": ult, "paginas": nuevo},
            ensure_ascii=False, indent=2))
    print(json.dumps(resultado, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
