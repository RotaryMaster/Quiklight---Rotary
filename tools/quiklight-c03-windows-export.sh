#!/usr/bin/env bash
set -Eeuo pipefail
BASE="$HOME/Projetos/QuikLight-MultiStrip-Builds"
BIN="$HOME/.local/bin/quiklight"
DATA="$HOME/.local/share/quiklight-rust"
ROOT="$HOME/Projetos/quiklight-glass-teste"
OUT="$HOME/Downloads/QuikLight-C03-Windows-Transfer-$(date +%Y%m%d-%H%M%S)-$$"
test -x "$BIN"
test -f "$DATA/config.toml"
SRC=""
for d in "$BASE"/v28-b051-c03-*/rust; do
  if test -f "$d/target/release/quiklight" && cmp -s "$BIN" "$d/target/release/quiklight"; then SRC="$d"; break; fi
done
test -n "$SRC" || { echo "ERRO: fonte correspondente ao binario atual nao encontrada"; exit 1; }
grep -q 'fn c03_calibrate' "$SRC/src/multi_strip.rs"
mkdir -p "$OUT"
python3 - "$SRC" "$ROOT" "$DATA" "$OUT" "$BIN" <<'PY'
import os, sys, pathlib, shutil, hashlib, zipfile, tomllib, json
src,root,data,out,binary=map(pathlib.Path,sys.argv[1:])
home=pathlib.Path.home()
skip={'.git','target','.venv','venv','__pycache__','.pytest_cache','.mypy_cache','node_modules','dist','build','backups','.ruff_cache'}
def ignore(p):
    return any(x in skip or x.startswith('venv-') for x in p.parts) or p.suffix.lower() in {'.pyc','.pyo','.zip','.tar','.gz','.exe','.dll','.so','.pdb','.log'}
def copytree(source,dest):
    if not source.is_dir(): return 0
    n=0
    for p in source.rglob('*'):
        rel=p.relative_to(source)
        if ignore(rel) or p.is_symlink() or not p.is_file(): continue
        q=dest/rel
        q.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(p,q); n+=1
    return n
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
active=[]
for p in pathlib.Path('/proc').glob('[0-9]*/cmdline'):
    try:
        if p.stat().st_uid!=os.getuid(): continue
        args=p.read_bytes().split(b'\0')
        for arg in args:
            f=pathlib.Path(os.fsdecode(arg))
            if f.name=='full_ui.py' and f.is_absolute() and f.is_file(): active.append(f.resolve())
    except (OSError,ValueError): pass
candidates=sorted(root.glob('Stage*/gui/full_ui.py'),key=lambda p:p.stat().st_mtime,reverse=True)
active=list(dict.fromkeys(active))
if len(active)>1: raise SystemExit('ERRO: mais de uma GUI Stage02 ativa; selecao ambigua')
gui=active[0] if active else (candidates[0] if candidates else None)
if not gui: raise SystemExit('ERRO: GUI Stage02 nao localizada')
stage=gui.parent.parent
print('GUI selecionada:',stage,'(processo ativo)' if active else '(candidato mais recente; confirmar)')
print('Rust:',copytree(src,out/'rust'),'arquivos')
print('Stage02:',copytree(stage,out/'stage02'),'arquivos')
legacy=home/'.local/share/quiklight-gui-qt'
print('GUI legado:',copytree(legacy,out/'legacy-gui'),'arquivos')
assert (out/'rust/Cargo.toml').is_file()
assert (out/'rust/Cargo.lock').is_file()
assert (out/'stage02/gui/full_ui.py').is_file()
private=out/'local-config'
private.mkdir()
shutil.copy2(data/'config.toml',private/'config.toml')
print('Presets:',copytree(data/'presets',private/'presets'),'arquivos')
cfg=tomllib.loads((private/'config.toml').read_text())
print('Fitas:',len(cfg.get('strip',[])),'Segmentos:',len(cfg.get('segment',[])))
assert sha(binary)==sha(src/'target/release/quiklight')
assert sha(data/'config.toml')==sha(private/'config.toml')
manifest={'baseline':'C03 Linux stable','binary_sha256':sha(binary),'source':str(src),'gui':str(stage),'gui_active_confirmed':bool(active),'strips':len(cfg.get('strip',[])),'segments':len(cfg.get('segment',[])),'preset_files':sorted(str(p.relative_to(private)) for p in (private/'presets').rglob('*') if p.is_file()) if (private/'presets').exists() else []}
(out/'manifest.json').write_text(json.dumps(manifest,indent=2))
(out/'LEIA-ME.txt').write_text('Pacote privado de transferencia de fontes e configuracao. NAO E instalador Windows. Nao publique local-config nem manifest.json. Preserve os mecanismos nativos Windows de captura/HID/autostart/shutdown. Validar formato de presets e remover vinculos Linux antes de importar.\n')
files=sorted(p for p in out.rglob('*') if p.is_file())
(out/'SHA256SUMS').write_text(''.join(f'{sha(p)}  {p.relative_to(out)}\n' for p in files))
archive=out.with_suffix('.zip')
with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED) as z:
    for p in sorted(out.rglob('*')):
        if p.is_file(): z.write(p,p.relative_to(out))
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
print('MANIFESTO:',json.dumps(manifest,ensure_ascii=False))
print('ZIP='+str(archive))
print('SHA256 ZIP='+sha(archive))
print('Tamanho ZIP:',archive.stat().st_size,'bytes')
PY
echo "=== EXPORTACAO CONCLUIDA SEM ALTERAR INSTALACAO ==="
