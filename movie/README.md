# Movie: reverse-engineering checkpoint 02

The ZX Spectrum game is running in a reference simulator. A playable new-game
snapshot, labelled disassembly, decoded sprites, room contents, conversation
data and reproducible scripts are saved here. **There is no Android build yet.**

The project target remains a complete Android recreation with the original
graphics, followed by an updated graphics pack. The English Spectrum 48K release
is the current reference.

![Original-tape new game](screens/new_game_ready.png)

## Start here

- **Playable snapshot:** [movie_new_game_ready.z80](snapshots/movie_new_game_ready.z80).
  It is stopped at the main loop, room `$96`, after normal keyboard input. Load
  it in a Spectrum emulator supporting 48K Z80 snapshots. It was checked with
  SkoolKit; other emulators have not been tested in this checkpoint.
- **Analysis baseline:** [movie_original_entry.z80](snapshots/movie_original_entry.z80).
  This is the original TZX loaded and unpacked, stopped at `$E000` before game
  initialisation. Use this for stable memory addresses and disassembly.
- **Findings:** [FINDINGS.md](FINDINGS.md), with evidence, limitations and next work.
- **Assembly:** [movie.asm](disassembly/movie.asm) and the editable
  [SkoolKit source](disassembly/movie.skool).
- **Browsable disassembly:** download/clone the repository and open
  `disassembly/html/movie/index.html` locally. GitHub displays HTML source rather
  than serving this as a website.
- **Recovered data:** [room records](analysis/room_records.json),
  [room templates](analysis/room_templates.json),
  [transition mappings](analysis/transition_remaps.json), and
  [font atlas](assets/font_atlas.png).
- **Checkpoint 02 extracts:** [sprite catalogue](analysis/sprites.json),
  [decoded world and runtime records](analysis/world.json), and
  [dictionary, replies and conversation dispatch](analysis/dialogue.json).
- **Sprite previews:** [page 1](assets/sprites/contact_sheet_01.png),
  [page 2](assets/sprites/contact_sheet_02.png),
  [page 3](assets/sprites/contact_sheet_03.png),
  [page 4](assets/sprites/contact_sheet_04.png). Individual PNGs retain their
  original dimensions and use transparent masks; the sheets enlarge them 2×.

The smaller intermediate snapshots are retained as research checkpoints. Files
named `loaded`, `menu`, `options`, `native_start` or `playable` are intermediate
states, sometimes mid-draw; **use `movie_new_game_ready.z80` to play**.

## Reproduce the analysis

Use Python 3.12 (the version used here) and an isolated virtual environment.
From the repository root:

```text
python -m venv .venv
```

Activate `.venv` using the normal command for your operating system, then:

```text
python -m pip install -r requirements.txt
python movie/scripts/extract_data.py
python movie/scripts/extract_sprites.py
python movie/scripts/verify_sprites.py
python movie/scripts/extract_world.py
python movie/scripts/extract_dialogue.py
python movie/scripts/build_disassembly.py
python movie/scripts/verify_algorithms.py
python movie/scripts/verify_checkpoint.py
python movie/scripts/verify_extraction.py
```

The final command rebuilds the checkpoint 02 extracts in a temporary directory
and compares every generated data file and PNG with the checked-in outputs.
The verified rebuild reproduced all **223** generated files byte-for-byte.
Python dependencies are pinned to the tested versions for image reproducibility.
It does not rerun the original tape loader or overwrite the reference snapshots.
Run these checks without Python's `-O` option, as assertions enforce the comparisons.

The saved snapshots are sufficient for those commands. To execute the original
tape loader and replay again, first run:

```text
python movie/scripts/rebuild_reference.py
```

That rebuild writes snapshots, execution maps and logs. It uses ordinary key
input, without game-state pokes. For a custom input run:

```text
python movie/scripts/run_keys.py movie/snapshots/movie_new_game_ready.z80 movie/snapshots/custom.z80 --step Q:0.4 --step NONE:0.4
```

Durations are simulated CPU seconds, not game ticks. The helper supports
`CS` (Caps Shift), `SS` (Symbol Shift), `ENTER`, `SPACE`, alphanumeric keys,
combinations such as `CS+0`, and `NONE`.

## Verification performed

- All 208 decoded sprite entries match the original renderer on three
  backgrounds, normally and horizontally reflected: **1,248 comparisons**.
  All 208 saved PNGs also match their decoded pixels and transparency.
- Room initialisation matches **3,679 bytes**. Isolated loading of all 255
  non-placeholder IDs agrees on **763 object positions and dimensions**, all
  **1,476 complete doorway records**, and **510 projection offsets**. This
  establishes decoding, not ordinary gameplay reachability.
- Five room-dependent doorway graphics pass a further **30** renderer checks.
- All **128 dictionary lookups**, **256 exact/nonmatching keyword checks**,
  **57 reply lookups** and **57 complete reply-buffer comparisons** pass.
- The full recorded input stream was replayed without an input-read mismatch.
  This is not evidence that every branch or room was exercised.
- The disassembly reassembled to the exact **42,240 bytes** at `$5B00–$FFFF`.
- All **256 seeds** of the recovered random-number recurrence matched Z80
  execution; five basic keyboard controls also matched.
- From the original-tape new-game state, a Q press changed the player's first
  position byte from 72 to 70 while remaining in room `$96`.
- The recovered font atlas and new-game/replay screenshots were visually checked.
- The full rebuild script reproduced the entry, new-game, movement and final
  replay snapshots byte-for-byte in a separate working copy.

## Contents and provenance

`inputs/` contains the source archives and recording, `snapshots/` the saved
machine states, `analysis/` machine-readable extracts and execution maps,
`assets/` extracted original data, `disassembly/` generated assembly and HTML,
`scripts/` the new analysis tooling, and `logs/` the execution records.

See [SOURCES.md](SOURCES.md) and [the hash manifest](analysis/source_manifest.json).
Original game content and third-party reference material retain their existing
attribution. These are research copies, not a claim that the original game has
been relicensed. The analysis tools are newly written for this project.
