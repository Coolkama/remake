#!/usr/bin/env python3
"""Produce a labelled, byte-exact starting disassembly with SkoolKit 10.2.

Automatic code grouping is a working classification, not proof of coverage.
Unidentified data is kept as bytes rather than guessed ASCII strings.
"""
import contextlib
import importlib
import json
from pathlib import Path

from skoolkit.snapshot import get_snapshot

ROOT = Path(__file__).resolve().parents[1]

# These labels describe only the portions inspected in checkpoint 01.
LABELS = {
    0x5B00: ('b', 'RoomRecords', 'Length-prefixed room records',
             '256 indexed records end at 695F. Indexed records do not establish reachability.'),
    0x6B00: ('c', 'LoadRoom', 'Build current room from packed records',
             'Reads current room ID at 8154; selects a record at 5B00 and a template at 7F00.'),
    0x6EA8: ('c', 'FindLengthPrefixedRecord', 'Find indexed length-prefixed record',
             'Input A=index, HL=table. Walk record lengths. Return HL=first payload byte, B=length-1.'),
    0x6EB6: ('c', 'DecodeObjectDimensions', 'Decode object descriptor fields',
             'Reads a two-byte descriptor indexed through 7D00. Full field semantics remain incomplete.'),
    0x6FEF: ('c', 'InitialiseRoomState', 'Initialise packed room state',
             'Traverses records from 5B00 until a zero length; modifies runtime placement data.'),
    0x7210: ('c', 'DrawSpeechGlyph', 'Draw a speech-bubble glyph',
             'Six stored rows at 9DEE + 6*code; appends a seventh blank row. Codes 03=space, 04..1D=A..Z.'),
    0x7283: ('c', 'ReadTextKey', 'Read and encode a keyboard character',
             'Calls ROM KEY_SCAN at 028E and decode at 0347. Includes special control keys and repeat suppression.'),
    0x7F00: ('b', 'RoomTemplates', 'Packed room-layout templates',
             '38 length-prefixed templates. Terminator at 7FB5; geometry is only partly decoded.'),
    0x8154: ('b', 'CurrentRoomId', 'Current room identifier',
             'New-game checkpoint is room 96. Transition routine E650 updates this byte.'),
    0x8200: ('b', 'PlayerRecord', 'Player runtime record',
             '32-byte record. Coordinates at offsets 02 and 04; Q-input test changed offset 02 from 72 to 70.'),
    0x9E00: ('b', 'SpeechFont', 'Verified speech font starts with space',
             'Space and A-Z occupy 27 glyphs of six bytes each, ending at 9EA1.'),
    0xA01C: ('b', 'RoomTransitionRemaps', 'Special room-transition triples',
             '46 triples: current room, proposed adjacent room, replacement room. Terminator at A0A6.'),
    0xD000: ('b', 'GraphicsPointerWindow', 'Graphics address lookup window',
             'F07B indexes this window by twice an 8-bit ID. Sprite formats and valid runtime entries remain incomplete.'),
    0xE000: ('c', 'GameEntry', 'Original-tape game entry',
             'Reference snapshot stops here after the tape loader has unpacked the game.'),
    0xE07A: ('c', 'UpdateObjects', 'Visit active object records',
             'Walks from 8140 in 16- or 32-byte increments according to flag bit 3; individual behaviours are not all named.'),
    0xE54E: ('c', 'NextRandomNibble', 'Self-modifying pseudo-random generator',
             'seed = 21*(seed+1) modulo 256; returns seed high nibble. Seed is the operand at E54F.'),
    0xE562: ('c', 'InitialiseGame', 'Initialise game and room',
             'Disables interrupts, sets SP=940C and seeds the generator from R. Enters title/options then room setup.'),
    0xE59B: ('c', 'GameLoop', 'Main gameplay loop',
             'Polls input, updates projection, redraws, updates actors, delays and checks transitions. Not every call is fully decoded.'),
    0xE5D5: ('c', 'FrameDelay', 'CPU delay adjusted by workload',
             'Subtracts F262 from a mutable target operand at E5DA/E5DB; clamps underflow to zero, then busy-waits.'),
    0xE650: ('c', 'CheckRoomTransition', 'Apply player room transition',
             'Reads high four bits of 821E. Adds +16, -16, +1 or -1 to room ID, then applies A01C remaps.'),
    0xEABB: ('c', 'TitleAndOptions', 'Title animation and option selection',
             'Temporarily changes ED4D from CALL to RET. Runtime self-modification here is intentional.'),
    0xEC8A: ('b', 'IntroText', 'Encoded title text',
             'Nine-byte lines; 03=space and 04..1D=A..Z. Dialogue elsewhere has not yet been decoded.'),
    0xED4D: ('c', 'PollControls', 'Poll and dispatch player controls',
             'First opcode is changed to RET during the title sequence, then restored to CALL.'),
    0xEF13: ('c', 'ReadControlDevice', 'Read configured input device',
             'Mode operand EF16 selects keyboard, Kempston, Sinclair or cursor-key translation. Not all branches occurred in the replay.'),
    0xEFE6: ('c', 'BeeperEffect', 'Beeper output loop',
             'Writes the Spectrum FE port. Sound effects are not yet catalogued.'),
    0xF000: ('c', 'ProjectObjects', 'Project active objects into screen coordinates',
             'Uses object positions and bounds, room offsets and a graphics-address lookup. Full occlusion logic remains incomplete.'),
    0xF07B: ('c', 'LookupGraphicsAddress', 'Look up graphics address',
             'Uses A from the alternate AF pair as an 8-bit index into the pointer window at D000; returns BC.'),
    0xF088: ('c', 'RedrawChangedObjects', 'Redraw changed screen regions',
             'Walks records from 8100 and consumes their dirty flag. Rendering helpers and masks still need decoding.'),
    0xFCD8: ('c', 'SampledBeeperEffect', 'Beeper effect with a mutable read pointer',
             'Uses pointer operand FCDC and writes its advanced value back at FCFC. The compared TAP differs here by one byte at entry.'),
}


def tool(name, args, output=None):
    module = importlib.import_module('skoolkit.' + name)
    if output:
        with Path(output).open('w') as f, contextlib.redirect_stdout(f):
            module.main([str(a) for a in args])
    else:
        module.main([str(a) for a in args])


def main():
    ds = ROOT / 'disassembly'; ds.mkdir(exist_ok=True)
    baseline = ROOT / 'snapshots/movie_original_entry.z80'
    maps = ['original_startup.map', 'attract.map', 'native_start.map',
            'native_playable.map', 'new_game_ready.map', 'movement.map',
            'replay_execution.map']
    pcs = set()
    for name in maps:
        pcs.update(int(s.lstrip('$'), 16) for s in
                   (ROOT / 'analysis' / name).read_text().splitlines())
    merged = ROOT / 'analysis/combined_execution.map'
    merged.write_text(''.join(f'${pc:04X}\n' for pc in sorted(pcs)))
    auto = ds / 'movie_auto.ctl'
    if not auto.exists():
        tool('sna2ctl', ['-h', '-s', '23296', '-m', merged, baseline], auto)
    boundaries = {}
    for line in auto.read_text().splitlines():
        parts = line.split()
        if parts and parts[0] in ('b', 'c', 't', 's', 'w'):
            boundaries[int(parts[1].lstrip('$'), 16)] = 'c' if parts[0] == 'c' else 'b'
    for address, (kind, *_rest) in LABELS.items(): boundaries[address] = kind
    lines = ['@ $5B00 start', '@ $5B00 org']
    previous = None
    for address, kind in sorted(boundaries.items()):
        if kind == 'b' and previous == 'b' and address not in LABELS: continue
        previous = kind
        label = LABELS.get(address)
        title = label[2] if label else ('Unidentified data' if kind == 'b' else 'Code block (provisional classification)')
        lines.append(f'{kind} ${address:04X} {title}')
        if label:
            lines.append(f'@ ${address:04X} label={label[1]}')
            lines.append(f'D ${address:04X} {label[3]}')
    (ds / 'movie.ctl').write_text('\n'.join(lines) + '\n')
    tool('sna2skool', ['-H', '-c', ds / 'movie.ctl', baseline], ds / 'movie.skool')
    tool('skool2asm', ['-H', '-q', ds / 'movie.skool'], ds / 'movie.asm')
    tool('skool2bin', [ds / 'movie.skool', ds / 'movie_reassembled.bin'])
    expected = bytes(get_snapshot(str(baseline))[0x5B00:])
    actual = (ds / 'movie_reassembled.bin').read_bytes()
    assert actual == expected, 'Disassembly did not round-trip to reference bytes'
    tool('skool2html', ['-H', '-q', '-1', '-d', ds / 'html', ds / 'movie.skool'])
    result = {'baseline': baseline.name, 'range': '5B00-FFFF',
              'bytes_round_tripped': len(actual), 'byte_exact': True,
              'combined_observed_pc_starts_including_rom': len(pcs),
              'combined_observed_pc_starts_in_game_ram': sum(p >= 0x5B00 for p in pcs),
              'labelled_blocks': len(LABELS),
              'warning': 'Observed PCs do not establish full code, branch or game coverage.'}
    (ROOT / 'analysis/disassembly_validation.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result))


if __name__ == '__main__': main()
