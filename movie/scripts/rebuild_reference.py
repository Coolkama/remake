#!/usr/bin/env python3
"""Reproduce tape-entry, new-game and replay checkpoints from bundled inputs.

Requires SkoolKit 10.2. This executes the Spectrum program; it does not translate
it into an Android game. No game RAM pokes are used. Run from any directory.
The tape load and full replay can take a few minutes.
"""
import contextlib
import importlib
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def tool(name, args, log):
    with (ROOT / 'logs' / log).open('w') as f:
        with contextlib.redirect_stdout(f), contextlib.redirect_stderr(f):
            importlib.import_module('skoolkit.' + name).main([str(x) for x in args])


def keys(source, target, steps, mapname, log, stop=None):
    args = [sys.executable, str(ROOT / 'scripts/run_keys.py'),
            str(ROOT / 'snapshots' / source), str(ROOT / 'snapshots' / target)]
    for step in steps: args += ['--step', step]
    args += ['--map', str(ROOT / 'analysis' / mapname)]
    if stop: args += ['--stop', stop]
    with (ROOT / 'logs' / log).open('w') as f:
        subprocess.run(args, stdout=f, stderr=subprocess.STDOUT, check=True)


def main():
    for directory in ['snapshots', 'screens', 'logs', 'analysis']:
        (ROOT / directory).mkdir(exist_ok=True)
    print('Loading original TZX to game entry E000...', flush=True)
    tool('tap2sna', ['-s', '57344', ROOT / 'inputs/Movie_original.tzx',
                    ROOT / 'snapshots/movie_original_entry.z80'], 'original_entry.log')
    print('Running title and ordinary keyboard input to a new game...', flush=True)
    tool('trace', ['-M', '105000000', '--map', ROOT / 'analysis/original_startup.map',
                   ROOT / 'snapshots/movie_original_entry.z80',
                   ROOT / 'snapshots/movie_original_menu.z80'], 'original_startup.log')
    keys('movie_original_menu.z80', 'movie_attract_150s.z80', ['NONE:120'],
         'attract.map', 'attract.log')
    keys('movie_attract_150s.z80', 'movie_native_start.z80',
         ['0:1', 'NONE:1', 'ENTER:0.2', 'NONE:1', 'ENTER:0.2', 'NONE:1',
          'ENTER:0.2', 'NONE:1', 'ENTER:0.2', 'NONE:3'],
         'native_start.map', 'native_start.log')
    keys('movie_native_start.z80', 'movie_playable.z80', ['NONE:8'],
         'native_playable.map', 'native_playable.log')
    keys('movie_playable.z80', 'movie_new_game_ready.z80', ['NONE:60'],
         'new_game_ready.map', 'new_game_ready.log', '0xE59B')
    keys('movie_new_game_ready.z80', 'movie_move_test.z80', ['Q:0.4', 'NONE:0.4'],
         'movement.map', 'movement.log')
    for stem in ['new_game_ready', 'move_test']:
        tool('sna2img', [ROOT / f'snapshots/movie_{stem}.z80',
                        ROOT / f'screens/movie_{stem}.png'], f'image_{stem}.log')
    print('Replaying all recorded input frames...', flush=True)
    tool('rzxplay', ['--no-screen', '--quiet', '--map', ROOT / 'analysis/replay_execution.map',
                     ROOT / 'inputs/movie.rzx', ROOT / 'snapshots/movie_replay_end.z80'], 'replay.log')
    tool('sna2img', [ROOT / 'snapshots/movie_replay_end.z80',
                    ROOT / 'screens/replay_end.png'], 'image_replay.log')
    print('Reference checkpoints rebuilt. Run extract_data.py, build_disassembly.py and verify_algorithms.py next.')


if __name__ == '__main__': main()
