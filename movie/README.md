# Movie: reverse-engineering checkpoint 09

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
- **Checkpoint 04:** [arrival inventory](analysis/arrival.csv) and
  [arrival validation](analysis/arrival_validation.json).
- **Checkpoint 03:** [room-side inventory](analysis/connectivity.csv) and
  [connectivity validation](analysis/connectivity_validation.json).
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
python movie/scripts/connectivity.py
python movie/scripts/arrival.py
python movie/scripts/mechanics.py
```

The verify_extraction.py command rebuilds the checkpoint 02 extracts in a temporary directory
and compares every generated data file and PNG with the checked-in outputs.
The verified rebuild reproduced all **223** generated files byte-for-byte.
Python dependencies are pinned to the tested versions for image reproducibility.
It does not rerun the original tape loader or overwrite the reference snapshots.
Run these checks without Python's `-O` option, as assertions enforce the comparisons.

The connectivity script reads the checked-in game memory image and compares
its reconstructed rules with isolated original Z80 routines. It writes the
1,020-row room-side inventory and validation report. The initial checkpoint 03
execution used a sparse fixture of exact relevant bytes fetched from GitHub;
a second extraction directly from the complete remote image reproduced both
output blob hashes. The full-image Python invocation remains to be rerun.

The saved snapshots and game memory image are sufficient for those commands. To execute the original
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

## Independent room rendering (checkpoint 06)

The JavaScript renderer reconstructs room $96 from the playable snapshot's
runtime records and sprite bytes, without executing Z80 code. Run from the
repository root with Node.js (no npm dependencies):

```text
node movie/scripts/render_room.js
```

[Independent rendering](analysis/render_room_96/rendered.png) ·
[Original crop](analysis/render_room_96/reference.png) ·
[Difference](analysis/render_room_96/difference.png) ·
[Validation](analysis/render_room_96/validation.json). All 42,624 compared
non-indicator pixels match, and 38 HUD indicator pixels differ. The scope is
one loaded room's monochrome bitmap, not a complete renderer or game.

## Rendering regression suite (checkpoint 07)

```text
node movie/scripts/render_suite.js
```

[Validation report](analysis/render_suite/validation.json) ·
[Second room (97)](analysis/render_suite/room_97_displayed.png) ·
[Reference](analysis/render_suite/room_97_reference.png).
Three gameplay snapshots in two rooms match all 42,624 compared room
pixels per snapshot when rendering the displayed state. Seven other saved
states are diagnostics only. Logical and displayed projection are kept
separate; the full HUD, dirty-rectangle rendering and arbitrary animation
states remain unverified.

## Independent packed-room loader (checkpoint 08)

```text
node movie/scripts/verify_independent_loader.js
```

[Loader source](scripts/load_room.js) · [Validation](analysis/independent_loader/validation.json).
All 255 non-placeholder IDs expand to the previous aggregate totals of 763
objects and 1,476 doorway records. Rooms 96 and 97 are reconstructed from
packed data and explicit player poses; three gameplay bitmap comparisons
match every pixel outside the existing HUD exclusion. Fresh-state loading
only; no gameplay simulation or all-room record-by-record equivalence yet.

## Whole-world rendering smoke test (checkpoint 09)

```text
python movie/scripts/verify_vertical.py
node movie/scripts/render_sweep.js
```

[Reflection validation](analysis/vertical_validation.json) ·
[Per-room sweep](analysis/render_sweep.json).
The masked vertical-reflection rule is verified against original Z80 draws;
all 255 non-placeholder IDs now generate nonempty fresh room scenes across
38 templates. This is renderability, not original-screen equivalence for
all 255 IDs. Three gameplay-display regressions remain exact outside the
HUD exclusion. Unmasked vertical reflection remains explicitly unsupported.

## Verification performed

- Checkpoint 05: 17,908 isolated original-routine comparisons passed for the
  collision interval, projection, pairwise depth relation, and animation
  lookup/idle/frame helpers. Full movement and rendering remain incomplete.
  [Validation report](analysis/mechanics_validation.json).

- Checkpoint 04: all 19,161 synthetic exit metadata cases and all 19,161
  corresponding arrival positions match the original Z80 routines. All
  538 directed links were tested. The 185 cases with lateral arrival outside
  the destination interior are preserved, not corrected. Collision and normal
  traversal are outside the scope of these tests.

- Checkpoint 03: 152 template masks, 14,456 boundary coordinate cases, 410
  threshold/enable cases and 1,020 destination proposals matched the isolated
  original Z80 instructions. All 46 remaps are used by the 269 reciprocal
  structural links. No ordinary traversal or physical collision claim is made.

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
