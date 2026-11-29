#!/usr/bin/env python3
"""Reproduce checkpoint 02 in isolation and compare every generated artifact."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from movie_binary import ROOT


def main():
    commands = ['extract_sprites.py', 'verify_sprites.py', 'extract_world.py', 'extract_dialogue.py']
    paths = []
    with tempfile.TemporaryDirectory(prefix='movie-checkpoint-02-') as temp:
        target = Path(temp) / 'movie'
        shutil.copytree(ROOT / 'scripts', target / 'scripts', ignore=shutil.ignore_patterns('__pycache__'))
        for folder in ('snapshots', 'analysis', 'assets'):
            (target / folder).mkdir()
        shutil.copy2(ROOT / 'snapshots/movie_original_entry.z80', target / 'snapshots/movie_original_entry.z80')
        for command in commands:
            completed = subprocess.run([sys.executable, str(target / 'scripts' / command)],
                                       cwd=temp, capture_output=True, text=True)
            if completed.returncode:
                raise RuntimeError(f'{command} failed:\n{completed.stdout}{completed.stderr}')
        outputs = sorted(p for folder in ('analysis', 'assets')
                         for p in (target / folder).rglob('*') if p.is_file())
        for generated in outputs:
            relative = generated.relative_to(target)
            actual = generated.read_bytes()
            assert actual == (ROOT / relative).read_bytes(), str(relative)
            paths.append({'path': relative.as_posix(), 'bytes': len(actual),
                          'sha256': hashlib.sha256(actual).hexdigest()})
    result = {'source_snapshot': 'movie_original_entry.z80', 'commands': commands,
              'generated_files_compared': len(paths), 'byte_exact': True,
              'source_snapshots_modified': False, 'files': paths}
    (ROOT / 'analysis/extraction_reproduction_validation.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({k: v for k, v in result.items() if k != 'files'}))


if __name__ == '__main__':
    main()
