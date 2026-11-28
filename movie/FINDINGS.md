# Movie reverse-engineering findings

Checkpoint 01 · 28 November 2026

## What is established

The original-release TZX has been loaded through its loader into a 48K Spectrum
snapshot. The saved entry point is `$E000`, which jumps to `$E562`. A separate
new-game snapshot reaches the gameplay loop at `$E59B` in room `$96`, and ordinary
keyboard input moves the player. This is an executable reference, not an Android
port.

The code uses self-modifying instructions. An operand difference between two
snapshots must not automatically be classified as a patch or corruption.

## Reference-image comparison

The convenient TAP package has a modified loading picture carrying a cracker
credit and a relocation stub at `$B9AD`. Its BASIC loader enters that stub, which
copies memory then jumps to `$E000`. The TZX is therefore the chosen baseline.

Comparing both images **at `$E000`**, after each loader has finished, gives just
one differing byte across `$5B00–$FFFF`: `$FCDC`, value `$00` in the TZX image and
`$60` in the TAP image. This byte is part of the mutable read-pointer operand of
the beeper routine at `$FCD8`; the routine writes the updated pointer back at
`$FCFC`. The comparison supports using the TZX as the reference while showing
that most loaded game bytes match. It does not establish identical loader
history or independently prove why that pointer differs.

`movie_original_loaded.z80` is an early stop inside the tape loader. It is kept
as an intermediate record and is **not** the reference entry snapshot.

## Recovered memory map

Addresses are Spectrum CPU addresses. Names below are analysis labels, not
recovered original source symbols.

| Address | Interpretation | Evidence and limit |
| --- | --- | --- |
| `$5B00–$695E` | 256 indexed, length-prefixed room records | Walked exactly to the zero terminator at `$695F`. Record `$00` is a one-byte placeholder. This is not 256 verified playable rooms. |
| `$6B00` | Build the current room | Reads current room ID, room record, template and placement data. Some payload formats remain undecoded. |
| `$6EA8` | Find indexed length-prefixed record | Walks length bytes; used for rooms and templates. |
| `$7F00–$7FB4` | 38 room-layout templates | Every template selector in the initial room table points within these 38 entries. |
| `$8140` | Start of active object walk | Objects use 16- or 32-byte records, selected by flag bit 3. |
| `$8154` | Current player room ID | Read by room loading and updated by transition logic. New-game value `$96`. |
| `$8200–$821F` | Player record | Special handling refers to `$8200`; position bytes at `$8202` and `$8204`. Q test changed `$8202`. Full structure still incomplete. |
| `$821E` | Transition flags among other state | Its high four bits select candidate movement to a neighbouring room. |
| `$9E00–$9EA1` | Space and A–Z speech font | 27 glyphs, 6 stored bytes per glyph, six significant high bits per row. |
| `$A01C–$A0A5` | 46 special transition triples | Current room, proposed adjacent ID, replacement ID. Terminator at `$A0A6`. Does not specify whether a door is open or usable. |
| `$D000` | Graphics-address lookup window | `$F07B` indexes by twice an 8-bit ID. Exported raw pointers are not a completed sprite catalogue. |
| `$E000` | Game entry | Jump to initialisation at `$E562`. |
| `$E07A` | Object update walk | Visits active records; individual behaviour handlers still require naming. |
| `$E54E` | Random-number routine | Exact arithmetic checked for all 256 starting seeds. |
| `$E59B` | Gameplay loop | Calls input, projection, redraw, actor updates, delay and transition routines. |
| `$E5D5` | Frame delay | Workload-adjusted busy wait with a mutable target operand. No native fixed-step timing has yet been specified. |
| `$E650` | Player room transition | Applies a direction delta then searches the special-transition triples. |
| `$EABB` | Title/options sequence | Temporarily disables control polling by replacing a CALL opcode with RET. |
| `$EC8A–$ECDA` | Intro text | Nine-byte lines using the recovered custom character encoding. |
| `$ED4D` / `$EF13` | Input dispatch / device read | Keyboard and joystick modes; the keyboard branch was checked directly. |
| `$F000` / `$F088` | Projection / redraw routines | Identified by record access and screen updates; occlusion and sprite decoding are unfinished. |
| `$EFE6` / `$FCD8` | Beeper routines | FE-port writes identified. Sound catalogue and native playback are unfinished. |

The contemporary research brief quotes a published count of 199 rooms. The
256-entry storage table does not resolve that count: it includes at least a
placeholder and special records, and reachability must be analysed before
reporting a playable-room total.

## Rules recovered so far

The random state is stored inside the instruction operand at `$E54F`:

```text
seed = (21 * (seed + 1)) modulo 256
result = seed >> 4
```

Initialisation seeds it from the Z80 R register. A faithful native recreation
will need a deliberate seed policy and matched starting states for comparisons.

Room transitions first add one of `+16`, `-16`, `+1`, `-1` to the current ID,
wrapping to eight bits. The table at `$A01C` can replace the proposed result.
This is an indexed world with special links; a simple rectangular adjacency map
would miss those links. Collision and doorway conditions are separate work.

The verified keyboard-mode masks are:

| Key | Returned mask | Control |
| --- | --- | --- |
| Caps Shift | `$02` | Left |
| Z | `$01` | Right |
| Q | `$08` | Up |
| Enter | `$04` | Down |
| 0 | `$10` | Fire / action selection |

Other keys share row-based controls; the table above records the five direct
checks performed. Text entry uses ROM keyboard scanning with custom encoding
and control-key handling. Speech codes `$04–$1D` represent A–Z and `$03` is a
space. The renderer appends a seventh blank row to each six-row glyph.

The title's decoded options prompt uses letter **O**, while the archived manual
says digit **0**. The supplied new-game snapshot avoids that startup ambiguity.
The full conversation dictionary, matching rules and replies have not yet been
recovered.

## Disassembly and execution coverage

The combined maps contain **5,381 observed instruction starts in game RAM**.
The replay alone contains 5,381 starts including ROM, of which **5,328** lie at
or above `$5B00`. These coincident totals refer to different sets and must not
be treated as a coverage percentage.

The labelled disassembly covers `$5B00–$FFFF` and reassembles to all **42,240
original bytes** exactly. It includes automatically grouped code blocks and
unidentified data. Byte equality proves preservation of the source memory; it
does not prove every code/data boundary, function name or interpretation.

There is at least one overlap when interpreting all runtime instruction starts
against the entry image (`$EE64`/`$EE65`). Runtime patches can change instruction
boundaries. Runtime snapshots and the recorded address map must be retained
alongside the entry-image disassembly.

The bundled RZX recording contains **55,354 frames**. SkoolKit replay completed
without an input-read mismatch and produced a final score screen displaying
`0.99` and `16%`. The ending trigger has not yet been traced, so this checkpoint
does not claim an independently verified successful ending. A single recording
also cannot validate every room, branch, random arrangement or failure case.

## Deliverables

- Original-entry and playable-new-game `.z80` snapshots, replay checkpoints and
  screenshots.
- Labelled `.ctl`, `.skool` and `.asm` files, reassembled bytes and local HTML
  disassembly.
- JSON/CSV room index, 38 raw templates and 46 transition remaps.
- Original-size PNG glyphs for space and A–Z, an atlas and raw font metadata.
- Encoded/decoded title lines and the raw graphics pointer window.
- Source hashes, execution maps, comparison evidence and reproducible Python
  scripts using SkoolKit 10.2.

## Next implementation work

1. Decode room payloads into persistent objects, geometry, doors and placement
   records. Reconcile reachable rooms with the reference map and room count.
2. Follow the graphics lookup through runtime sprite selection, masks and
   drawing routines. Export scenery and all character animation frames with
   stable IDs and anchors.
3. Decode conversation vocabulary and progression rules; identify the recording
   item and verify the original ending trigger.
4. Reconstruct collision, actor behaviour, inventory, combat and sound, using
   controlled reference scenarios for each system.
5. Introduce a shared C# simulation and original-graphics renderer, then an
   Android host. The required first release is the complete game; the current
   checkpoint does not meet that release milestone.
