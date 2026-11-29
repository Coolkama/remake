# Movie reverse-engineering findings

Checkpoint 09 · 29 November 2026

Continuation of checkpoint 01 (840b6fb) and checkpoint 02 (6f25ba9).
Checkpoint 02 completed static graphics, room-content and dialogue extraction.
Checkpoint 03 adds a verified structural connectivity inventory. Checkpoint 04
verifies the exit metadata and arrival positioning algorithms. This is not a
completed game port or a complete behavioural specification.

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
| `$6B00` | Build the current room | Packed positions, extents, templates, doorway records and loader overrides now have verified extracts. Actor behaviour remains incomplete. |
| `$6EA8` | Find indexed length-prefixed record | Walks length bytes; used for rooms and templates. |
| `$7F00–$7FB4` | 38 room-layout templates | Every template selector in the initial room table points within these 38 entries. |
| `$8140` | Start of active object walk | Objects use 16- or 32-byte records, selected by flag bit 3. |
| `$8154` | Current player room ID | Read by room loading and updated by transition logic. New-game value `$96`. |
| `$8200–$821F` | Player record | Special handling refers to `$8200`; position bytes at `$8202` and `$8204`. Q test changed `$8202`. Full structure still incomplete. |
| `$821E` | Transition flags among other state | Its high four bits select candidate movement to a neighbouring room. |
| `$9E00–$9EA1` | Space and A–Z speech font | 27 glyphs, 6 stored bytes per glyph, six significant high bits per row. |
| `$A01C–$A0A5` | 46 special transition triples | Current room, proposed adjacent ID, replacement ID. Terminator at `$A0A6`. Does not specify whether a door is open or usable. |
| `$D000` | Graphics-address lookup window | `$F07B` indexes by twice an 8-bit ID. 208 entry-image slots decode into four formats; 48 slots are rejected. Runtime changes are tracked separately. |
| `$E000` | Game entry | Jump to initialisation at `$E562`. |
| `$E07A` | Object update walk | Visits active records; individual behaviour handlers still require naming. |
| `$E54E` | Random-number routine | Exact arithmetic checked for all 256 starting seeds. |
| `$E59B` | Gameplay loop | Calls input, projection, redraw, actor updates, delay and transition routines. |
| `$E5D5` | Frame delay | Workload-adjusted busy wait with a mutable target operand. No native fixed-step timing has yet been specified. |
| `$E650` | Player room transition | Applies a direction delta then searches the special-transition triples. |
| `$EABB` | Title/options sequence | Temporarily disables control polling by replacing a CALL opcode with RET. |
| `$EC8A–$ECDA` | Intro text | Nine-byte lines using the recovered custom character encoding. |
| `$ED4D` / `$EF13` | Input dispatch / device read | Keyboard and joystick modes; the keyboard branch was checked directly. |
| `$F000` / `$F088` | Projection / redraw routines | Identified by record access and screen updates; sprite pixels and masks are decoded, while complete scene occlusion remains unfinished. |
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
The static conversation dictionary, exact-word matcher and stored reply bank
are now recovered. Dynamic replies and the full state-dependent action flow
remain unfinished.

## Graphics extraction

[`sprites.json`](analysis/sprites.json) contains **208 decodable lookup entries**,
including a blank entry and shared/reused data. It is not a claim of 208 unique
characters, objects or animation sequences. **48 slots** fail the observed
format/range checks and remain explicitly recorded, rather than exported as
valid images.

The low three header bits encode byte width minus one. The next byte is total
height. The top two header bits select these layouts:

| Header kind | Layout | Decoded entries |
| --- | --- | ---: |
| 0 | Composite vertical strips: strip height, bitmap pointer and mask pointer | 100 |
| 1 | Bitmap after a shared mask pointer | 16 |
| 2 | Bitmap followed by its mask | 87 |
| 3 | Unmasked one- or two-byte-wide graphic | 5 |

For composite sprites, the strip count is `((header >> 4) & 3) + 1 + ((header >> 3) & 1)`.
Stored mask bytes are reversed through the table at `$8000`; bitmap bytes are
already in drawing order. Composition is `(background AND mask) OR bitmap`.
The PNG alpha channel preserves black opaque pixels as well as white pixels.

The independent decoder matches the original renderer at `$F29B` for all 208
entries over backgrounds `$00`, `$55` and `$FF`, both normally and horizontally
reflected: **1,248 comparisons with no differences**. PNGs are also checked on
black and white backgrounds. Character/scenery contact sheets were visually
inspected. Sub-byte shifts, clipping, vertical renderer flags, animation
selection and full-scene depth ordering are outside these checks. In particular,
the vertical flag must not be assumed to mean a simple whole-PNG reversal for
composite sprites.

The room loader modifies sprite `$E5` to combine doorway and wall imagery. All
255 inspected room IDs produce **five distinct entry/room-loaded variants**.
They are exported in [`assets/room_variants`](assets/room_variants), referenced
by room in `world.json`, and checked against the renderer in another 30 cases.
Other runtime animation/data changes are not yet catalogued.

## Room contents and loader rules

[`world.json`](analysis/world.json) decodes each non-placeholder record from
`$5B00` after reproducing initialisation at `$6FEF`. Initialisation agrees on
all **3,679 room-table bytes**. Placements use either a compact index through
`$B846` or explicit coordinates: an odd first byte stores `2*z + 1`, followed
by X and Y. Object-stream byte `$FF` links to another stream with a pointer
and length. Orientation codes are packed four to a byte.

The descriptor at `$7D00 + 2*object_kind` stores five bits of X extent, five
of Y extent and six of Z extent. Orientation codes 1 and 2 swap X/Y extents.
The loader then applies additional rules, so stored coordinates and final
runtime coordinates must remain separate:

- Kinds `$E1` and `$A8` are raised to Z=`$44` by `$6DEB`.
- Mutable actor slots below kind `$A6` receive extents `(3, 3, 36)` when active.
  Removed actor slots with Z below `$20` receive a zero Z extent and blank ID.
- Actor facing/graphics can depend on the Z80 R register; their captured raw
  records are inspection fixtures, not a prescribed random seed policy.

Each template doorway expands into three 16-byte records. Independent Python
construction matches all **1,476 doorway records byte-for-byte**. All **763
object placements** match the loader on X/Y/Z and all three extents. Both room
projection offsets match for all 255 inspected IDs; IDs `$FC–$FF` add two to
the vertical offset.

These are **isolated loader calls**, using synthetic room selections. They do
not demonstrate normal travel to every ID. There are 77 three-byte records
with no object payload; some still have template doors. Neither this count nor
the 255 loadable IDs resolves the published **199-room** claim. Door traversal,
open boundaries, blockers and special links still need combined reachability
analysis.

## Conversation data

[`dialogue.json`](analysis/dialogue.json) includes the complete **128-entry
dictionary** at `$7A0E–$7C19` and **57 stored reply streams** at `$76B8–$77DA`.
Words include `FOLLOW`, `SHIFRA`, `PASSWORD` and `WHISKY`. Each word begins with
bit 7 set; `$FF` at `$7C1A` ends the dictionary. Duplicate entries and unusual
spacing are preserved rather than normalised.

The matcher at `$75E3/$75E6` compares exact encoded word content and length,
ignoring bit 7. All 128 lookups and matches pass; appending `X` to each word
causes rejection. This directly tests the matching routine, bypassing the
interactive input path. Static inspection shows the tokeniser replaces full
stops, commas, question marks and exclamation marks with spaces, retaining
apostrophes.

Reply streams mix dictionary indices, spacing controls and terminal
punctuation. All 57 reply pointers and complete 64-byte destination-buffer
windows match original execution at `$77EE` and `$EA53`. The output records
preserve the nine-column layout. Reply 21 skips over an existing terminator at
character 27; extraction preserves that behaviour rather than adding a space.

Keyword/handler tables, nested keyword conditions, room-specific tables and
the **18 room/progression pairs** at `$72F8` are exported with raw bytes and
addresses. Earlier room branches can bypass later reply-table entries, so a
table entry alone is not proof that a particular line is spoken in that room.
The text copied by the apparent final condition is ` PLAY IT  AGAIN,   SAM.`;
reaching that branch in an ordinary fresh game remains unverified. Dynamic
replies, NPC decisions, action effects and puzzle solutions are not complete.

## Checkpoint 02 reproduction

Run the commands in [README.md](README.md). `verify_extraction.py` creates an
isolated temporary copy containing only scripts and the original-entry snapshot,
rebuilds the new extracts, and checks every generated JSON/PNG against the
repository. Results are retained in `analysis/extraction_reproduction_validation.json`.
The original input and snapshot hashes remain covered by `verify_checkpoint.py`.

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
- JSON/CSV room index, 38 raw templates and 46 transition remaps, plus decoded
  placements, geometry, doorway and runtime records for 255 table IDs.
- 208 source-sized sprite PNGs, four contact sheets, five runtime doorway
  variants and their bitmap/mask/piece metadata.
- Conversation dictionary, stored replies, dispatch tables and progression
  records, with original-routine comparison reports.
- Original-size PNG glyphs for space and A–Z, an atlas and raw font metadata.
- Encoded/decoded title lines and the raw graphics pointer window.
- Source hashes, execution maps, comparison evidence and reproducible Python
  scripts using SkoolKit 10.2.

## Checkpoint 03: structural world connectivity

The room-side inventory is in [connectivity.csv](analysis/connectivity.csv),
with [validation results](analysis/connectivity_validation.json) and the
[reproduction script](scripts/connectivity.py). It preserves all four sides
of every non-placeholder record, including blocked sides and both the raw
and remapped destination IDs. Allowed ranges are inclusive decimal coordinates
along the other horizontal axis for a synthetic actor with extent 3.

### Boundary algorithm

- $6B99–$6C16 constructs the four masks at $8432, $8435, $8438 and $843B.
  The initial mask is (1 << ((other_axis_max - 64) / 16)) - 1, using integer
  division; each template doorway clears bits by AND with $7E rotated left
  by twice ((door_code & 12) / 4 + 1).
- $E4A5–$E54D tests the horizontal clamp, wall bits (8, 4, 2, 1),
  and doorway mask. For an extent-3 actor the interior coordinate limits are
  70 and axis_max - 6 inclusive. If a wall exists, the mask bit selected by
  rotating $80 left by ((other_coordinate - $30) & $FF) >> 4 must be zero.
  A walled opening requires displacement of at least 12 beyond the clamp;
  an open boundary requires no additional 12-unit threshold. Bit 1 of the
  actor byte at offset $1E must be set for a transition; the output high
  nibble encodes the side. This is not a substitute for actor/object collision.
- $E65D–$E690 maps those flags to room deltas and applies all 46 remaps.

| Side | Flag | Delta | Wall bit |
| --- | --- | ---: | ---: |
| X low | $10 | -1 | 8 |
| X high | $20 | +1 | 4 |
| Y low | $40 | -16 | 2 |
| Y high | $80 | +16 | 1 |

The saved new-game player record has horizontal extents 3, 3 and flag byte
$02 at $821E. Isolated tests use these values, deliberately position the
actor beyond the boundary and bypass object collisions, movement and state.

### Results

| Measure | Count |
| --- | ---: |
| Template masks compared | 152 |
| Boundary coordinate cases | 14,456 |
| Threshold and enable cases | 410 |
| Destination proposals compared | 1,020 |
| Mismatches | 0 |
| Structurally connected IDs from $96 | 255 |
| Permitted directed edges / reciprocal pairs | 538 / 269 |
| Blocked sides | 482 |
| Nonreciprocal directed edges | 0 |
| Open-boundary pairs / doorway pairs | 25 / 244 |
| Special remaps used | 46 |

The sole structural exit from the starting ID $96 is X high to $97.
All non-placeholder IDs are connected in this graph. A breadth-first search
is not a normal-play proof. The Pavero reference map visually includes
continuous corridor sections. Merging the 25 reciprocal open-boundary links
gives 230 areas (226 singleton IDs and groups of 3, 5, 8 and 13 IDs), not 199.
The published 199-room count remains unresolved; do not delete valid records
or assume that all 255 IDs are ordinarily traversable.

### Evidence and reproduction scope

The handover environment cannot clone GitHub directly. Exact room headers,
templates, geometry, remap data and original instruction bytes were extracted
from the GitHub checkpoint 02 image into a sparse local fixture. SkoolKit 10.2
under Python 3.13 executed the mask construction fragment, boundary routine
and transition routine against those bytes, with synthetic register/actor
states. An independent JavaScript extraction from the full 42,240-byte remote
image generated exactly the same CSV and validation JSON Git blob hashes.
The committed script is byte-identical to the locally tested script and is
designed to run on the full checked-in memory image; that full-image Python
rerun and earlier regression suite are not yet executed in this environment.

Next: test controlled normal movement through doorways, actor arrival
placement ($E5F6), collision and state-dependent restrictions; compare room
IDs against the reference map without presuming its counting convention.
Then proceed with rendering, animation and occlusion.


## Checkpoint 04: room exit metadata and arrival positioning

The exit routine at $E4A5–$E54D stores two bytes at $8155/$8156 for the
player, in addition to the transition flags at $821E. The arrival routine
at $E5F2/$E5F6 consumes that metadata after the destination room is loaded.
This algorithm is verified against synthetic boundary crossings, not actual
walking through doors.

- Open boundary: metadata $F9,$FF. The orthogonal coordinate is retained.
- Walled opening: metadata $04,ordinal, where ordinal is the zero-based
  rank of the selected free 16-unit slot in the source wall mask, scanning
  from the least significant bit. The selected slot index is
  ((other_coordinate - $30) & $FF) >> 4; count zero bits up to and including
  that slot, then subtract one.
- Arrival along the crossed axis: for a high-side exit, (64-offset) & 255;
  for a low-side exit, (destination_axis_max+offset) & 255.
- For a walled opening, scan the destination's opposite wall mask in the
  same least-significant-bit-first order for the ordinal-th zero bit, with
  zero-based bit index i. The other coordinate becomes
  ((64+16*i) & 255) OR (source_other_coordinate & 15). SRL shifts in zeros.
- The transition high nibble is cleared; the lower flags are retained.

For example, crossing X high from $96 to $97 maps source Y=112..143 to
destination Y=80..111, with arrival X=60. Returning X low maps
Y=80..111 to Y=112..143 with arrival X=180.

| Measure | Count |
| --- | ---: |
| Directed structural links | 538 |
| Walled / open links | 488 / 50 |
| Exit metadata comparisons | 19,161 |
| Arrival coordinate comparisons | 19,161 |
| Mismatches against isolated original code | 0 |
| Arrivals laterally outside interior bounds | 185 |
| Directed links with those edge cases | 37 |
| Arrivals blocked by destination wall mask | 0 |

Every structural pair agrees on whether the crossing is walled or open.
The 185 edge cases are all walled crossings along the X axis, five
coordinates at each of 37 directed links. Do not clamp them in a remake
without studying subsequent movement/collision. See the exact source
coordinate ranges in [arrival_validation.json](analysis/arrival_validation.json).

The [arrival inventory](analysis/arrival.csv) includes source coordinate
ranges, destination X/Y extrema and observed exit ordinals per directed
link. [arrival.py](scripts/arrival.py) reproduces the results, using the
template setup and boundary helpers from connectivity.py.

Evidence: SkoolKit 10.2 executed the relevant exact original instruction
and table bytes fetched from the repository, in a sparse local fixture.
The tested Python script matches the committed Git blob byte-for-byte.
An independently implemented JavaScript extraction from the complete
remote 42,240-byte image generated identical CSV and JSON blob hashes.
The full-image Python rerun, ordinary keyboard movement and collision
tests are still outstanding because direct cloning/download is unavailable
in the handover environment. The synthetic calls set up actor positions
and copy the handoff data into the destination template state rather than
running the complete game loop or room loader.



## Checkpoint 05: collision interval, projection, depth and animation primitives

This checkpoint covers three areas but does not finish their complete game-loop
implementations. All comparisons below used SkoolKit 10.2 with exact original
routine and relevant data bytes retrieved from the checkpoint 04 memory image,
in a sparse fixture (SHA-256 d8faa2fb81044f68fb300982e1c77e5cd21b4f275897b7ffcab649c95efaec94).
The fixture is not a complete playable snapshot. Python 3.13.5 was used.

| Test | Comparisons |
| --- | ---: |
| One-axis collision interval at $E48B | 6,845 |
| Object projection at $F000 | 3,000 |
| Pairwise depth relation at $F668–$F6AE | 6,000 |
| Animation sequence lookup at $E260 | 15 |
| Idle sprite selection at $E193 | 1,280 |
| Frame advance at $E120 | 768 |
| Total | 17,908 |

All passed. The report preserves the random seed (1986 in the script), selected
sprite IDs, 27 depth-relation case counts and 15 marked animation entries.
The full-image regression remains to be run; the committed script and report
match the locally tested files by their Git blob hashes.

### Collision primitive

$E48B subtracts the unsigned coordinates addressed by DE and HL, takes the
absolute distance, and subtracts the forward extent of the earlier coordinate.
On equal coordinates the HL extent is selected. Carry indicates that distance
is strictly less than that extent. The accumulator result wraps to a byte.
This is a one-axis helper, not a complete 3D collision predicate. $E2ED onward
also tests centred horizontal and vertical extents, collision responses and
special object/doorway cases. Full motion, collision response and normal
door traversal remain open.

### Isometric projection and depth

For the tested active records with dirty/forced-update state, $F000 chooses a
sprite-specific offset from the $695F or $6997 list (flag bit 1 selects the
list). Start the group at 254, increment on $FF separators, stop on the
matching ID or use zero at the list terminator, and add two if the ID is below
$A4. All additions wrap as in the Z80 code.

- X = x - ex + y - ey + room_x_offset - 128 - group, modulo 256;
  replace zero with one.
- Y = arithmetic-shift-right-by-one of (y - ey - x - ex) as a signed byte,
  plus z and room_y_offset, modulo 256. The Y coordinate uses the original
  internal bottom-up convention rather than native top-down screen pixels.
- The sprite header supplies byte width minus one in its low three bits;
  multiply the resulting byte width by eight. The next byte is height.
- At $F747, if projected X plus width carries, the previous X and width
  are restored. The synthetic tests initialise these previous values to zero.
  The pointer recorded at offsets $0C/$0D addresses the height byte.

The 3,000 comparisons use 15 representative sprite IDs, four record flag
combinations and seeded coordinate/extent/offset samples. This is not an
exhaustive test of all record states, runtime graphics or clipping.

At $F668 the original renderer computes three ternary relations for two
objects, A (DE) and B (HL). For each axis use relation 0 if A_min >= B_max,
else 2 if B_min >= A_max, else 1. Horizontal bounds are centre +/- extent;
vertical bounds start at z and extend upward. The code folds the relations
into c = 9*x_relation + 3*y_relation + z_relation. Its lookup uses the
27 bytes beginning at $F6BE (the instruction adds $FF00 + c to $F7BE);
only value 1 passes the subsequent DEC A / JR NZ test. The bytes include
overlapping instruction/data usage; do not substitute a guessed ordering.
All 27 relation keys were reached in the 6,000 synthetic in-range tests.
The complete scene-list construction, ordering cycles, clipping, dirty
rectangles and composed screenshot equivalence remain outstanding.

### Animation primitives

$E260 finds the indexed high-bit marker beginning at $E003. There are 15
marked entries before $E071, including the single-byte terminal marker $80.
The report records raw bytes and low-seven-bit frame offsets; these are not
yet a complete action-to-sequence catalogue. $E120 increments the frame
pointer, selects sprite = frame byte + object offset $1C, sets the redraw bit
and sets/clears reflection bit 1 according to bit 5. The tested frame bytes
have their high bit clear, as in the normal advance path. $E193 clears the
animation state at offset $17 and chooses the idle sprite from base + 1 or
base + $58 using the object's flag byte (tested for every flag value and five
base offsets). Full action dispatch, timing, movement deltas, end-of-sequence
handling and character-specific animation mapping remain open.

Reproduce via `python movie/scripts/mechanics.py` on the original complete
memory image, or inspect [mechanics_validation.json](analysis/mechanics_validation.json).
The test script and result were saved in GitHub; local tests used a sparse
fixture because direct cloning is unavailable.


## Checkpoint 06: independent full-room bitmap composition

A dependency-free JavaScript renderer, [render_room.js](scripts/render_room.js),
reconstructs the loaded new-game room $96 directly from the saved runtime
snapshot (no Z80 execution, original screen pixels are read only for comparison).
This prototype is an analysis tool for the future C# renderer, not an Android
build or a replacement for the original room loader.

The compositor:

- Walks the active 16- or 32-byte records from $8100 and skips blank sprite IDs.
- Independently projects all 21 visible records using the recovered $F000
  algorithm and the runtime room offsets; compares X, width, Y, height and
  graphics pointer against the stored projection fields.
- Draws 28 wall segments from the four runtime wall origins at $8430,
  $8433, $8436 and $8439 (mask bytes at $8432, $8435, $8438 and $843B),
  the wall flags at $F1B5 and runtime wall graphics pointer operands.
  Each segment steps 16 horizontally and +/-8 vertically.
- Reuses the four recovered bitmap/mask formats, horizontal reflection and
  original bit-reversed masks. Native screen top-down placement for stored
  bottom-up Y is 192 - projected_y - sprite_height.
- Applies the recovered ternary depth relation and follows predecessor links
  to construct a full-frame draw order. The tested room has no dependency
  cycles. The full-scene sort/dirty-rectangle algorithm is not established as
  equivalent for other states.
- Composites pixels using (background AND mask) OR bitmap. No part of the
  original screen image is copied into the reconstruction.

| Measure | Result |
| --- | ---: |
| Visible objects | 21 |
| Independently calculated projections matching saved records | 21/21 |
| Wall segments | 28 |
| Upper display bitmap (256 x 168) | 43,008 pixels |
| Different pixels in upper display | 38 |
| Extra rendered pixels | 0 |
| Missing pixels | 38 |
| Difference bounding box (inclusive, top-down) | x=2..15, y=156..163 |
| Room bitmap comparison excluding interface rectangle | 42,624 pixels |
| Different pixels outside interface rectangle | 0 |

The 38 differences form the movement indicator shown at the bottom-left of
the original screenshot. The report explicitly excludes the 24 x 16 rectangle
(x=0..23, y=152..167); the lower 24-row HUD is also outside the test. Both the
unmasked comparison and the difference bounds are retained, rather than
presenting a cropped comparison as a whole-screen match.

Evidence: [independent render](analysis/render_room_96/rendered.png),
[original bitmap crop](analysis/render_room_96/reference.png),
[difference bitmap](analysis/render_room_96/difference.png) and
[validation](analysis/render_room_96/validation.json). All PNGs are 256 x 168
1-bit monochrome images.

To reproduce from the repository root with Node.js:

    node movie/scripts/render_room.js

The functions were executed directly against the complete GitHub runtime
snapshot in a JavaScript isolate. The Node CLI wrapper has not independently
been executed locally; direct cloning/download is unavailable. No npm
packages are required. The snapshot's Git blob hash is recorded in the
validation JSON.

Limitations: runtime object records, wall masks and wall graphics are inputs
from the saved loaded game. The room loader itself has not been independently
reimplemented here. Only room $96 in this saved state has been checked.
Vertical sprite reflection, general clipping, depth-cycle equivalence,
dirty rectangles, the Spectrum colour attributes, HUD, and multi-room
movement/animation rendering still need verification. Do not report this
as full rendering equivalence.

Next: expand independent screenshot comparisons to different rooms and
animation states, handle unsupported flags and ordering cycles, then
implement and test the C# equivalent.


## Checkpoint 07: multi-state rendering and display-state separation

The independent compositor was exercised on ten existing saved snapshots.
Three are gameplay-display fixtures. Two are stops inside the drawing code
and five have non-room/title/attract/final displays. Do not count the latter
seven as room-equivalence tests, even where a blank display happens to match.

| Snapshot | PC | Room | Visible records | Logical differences | Displayed differences |
| --- | --- | --- | ---: | ---: | ---: |
| movie_new_game_ready | $E59B | $96 | 21 | 0 | 0 |
| movie_move_test | $7904 | $96 | 21 | 0 | 0 |
| replay_frame_2500 | $E5E7 | $97 | 13 | 195 | 0 |

Differences in the table exclude the same 24x16 movement-indicator rectangle
as checkpoint 06. The three gameplay fixtures each compare 42,624 pixels.
All three have exactly 38 upper-display differences, all within x=2..15,
y=156..163, and zero scene-order cycle fallbacks. Room $97 has 20 wall
segments. The player moves from X=72 to X=70 in the two $96 states.

The room $97 snapshot is stopped inside the frame delay, after object
updates and before the next projection/redraw. Its player record at $8200
has flags $A9 (dirty bit set), logical sprite ID $01 and position (84,101,32).
Recomputing projection gives [81,16,106,41,$A4A1] (X,width,Y,height,height
pointer). The stored projection at offsets $08..$0D instead contains
[83,16,106,40,$BFC9], corresponding to sprite $0A. The previous projection
and pointer at offsets $10..$13 and $0E..$0F agree with those stored fields.

$F088 consumes the dirty bit, and $F0A5..$F0F4 forms the union of old and
new projection bounds, then copies the projected fields and pointer to
the previous fields. The main loop at $E59B calls projection and redraw
before actor updates; therefore a snapshot need not have a screen matching
its current logical sprite.

The renderer now exposes three explicit modes:

- logical (default): independently calculate projection from current logical
  state and sprite ID. The original checkpoint 06 behaviour is unchanged.
- stored: use the saved projected fields at offsets $08..$0D.
- displayed: for 32-byte records use previous fields at $10..$13 and
  pointer at $0E..$0F; 16-byte records use the stored fields.

All modes report logical projection mismatches separately. Displayed mode
is a comparison aid, not a complete reconstruction of historical actor
state: current reflection, extents and ordering are still used, and blank
logical IDs are skipped. It is not expected to recreate arbitrary mid-draw
or mid-update snapshots. In room $97 all 195 logical-state room differences
are confined to the player area. Stored and displayed modes both match the
reference bitmap exactly outside the indicator. A full dirty-rectangle
renderer and general animation timing have not been recovered.

Evidence: [regression report](analysis/render_suite/validation.json),
[room 97 logical render](analysis/render_suite/room_97_logical.png),
[room 97 displayed render](analysis/render_suite/room_97_displayed.png),
[original crop](analysis/render_suite/room_97_reference.png), and
[difference](analysis/render_suite/room_97_difference.png).

Reproduce with Node.js from the repository root:

    node movie/scripts/render_suite.js

The renderer computations were exercised directly in a JavaScript isolate
against the complete GitHub snapshot bytes; the Node CLI regression runner
has not itself been executed locally. The report records the measured
results and source blob hashes. No new emulator gameplay was executed and
no new snapshots were generated in this checkpoint. The two intermediate
redraw samples have 226 and 77 differing room pixels, respectively; the
non-room display samples are also retained in the report.

For the native engine, preserve logical, projected and displayed state
separately in the update sequence. Next: obtain more complete gameplay
checkpoints across different room templates and animated actors, verify
vertical reflection and clipping, recover HUD/attributes, and reconstruct
room loading before translating the renderer to C#.


## Checkpoint 08: independent packed-room loader

[load_room.js](scripts/load_room.js) reconstructs the fresh initial room
state directly from the original-entry 42,240-byte memory image, without
Z80 execution or preloaded gameplay room records. It first converts initial
movable positions ($6FEF), then resolves length-prefixed room/template
records, compact/explicit placements, linked object streams, orientation
bits and packed extents. It constructs the three records for each doorway,
applies the movable and special-object rules, calculates wall origins,
masks, offsets, graphics pointers and the mutable $E5 doorway bitmap.

All 255 non-placeholder room IDs expand, using all 38 templates, to 763
object records and 1,476 doorway records, matching the checkpoint 02
aggregate totals. This is an aggregate-count check, not a record-by-record
oracle comparison of every room. The loader takes explicit low R bits for
initial actor facing; its default is zero rather than a simulated refresh
register or verified random-state policy.

Three gameplay fixtures use independently constructed room records and
explicit player poses. For the displayed replay frame in room $97 the
pose includes sprite $0A rather than the pending logical sprite $01.
No stored projection fields, wall records, object placements, sprite
patch bytes, or screen pixels are copied from these gameplay snapshots.
The original screen is only used as the comparison target. The original
entry image supplies the static packed data and graphics.

| Fixture | Room | Constructed room records | Non-HUD pixel differences |
| --- | --- | ---: | ---: |
| movie_new_game_ready | $96 | 20 | 0 |
| movie_move_test | $96 | 20 | 0 |
| replay_frame_2500 | $97 | 12 | 0 |

Across these fixtures the first eight bytes of every constructed room
record match (ignoring the dirty bit, which differs for one object in the
first fixture). This compares flags, sprite ID, X/Y/Z and extents, not all
16/32 bytes of mutable record state. All 36 wall-origin/mask bytes, 354
mutable doorway bitmap bytes, and 24 wall-pointer/offset/flag bytes match
the saved states. All 127,872 pixels outside the previous HUD exclusion
match. Each upper-display comparison still differs by 38 indicator pixels.
The previous logical/displayed timing limitation remains; the player pose
here is prescribed by the fixture, not generated by a simulated movement
or animation update.

The implemented loader is fresh-state only. Room contents modified during
play, item persistence, actor state transfer, live animation, and the
special persistent records before $8220 are not simulated. Those persistent
slots are initially blank; the test explicitly inserts a single player
record. Runtime actor-facing rules, exact full record contents and wall
variants in other rooms still need original-routine comparisons. The
renderer also still rejects its unsupported vertical flag and is not
verified for all templates.

Reproduce with Node.js from the repository root:

    node movie/scripts/verify_independent_loader.js

The [validation report](analysis/independent_loader/validation.json) records
all three poses, source snapshot hashes, and comparison results. The loader
and equivalent logical compositor were executed in a JavaScript isolate
against the complete original-entry image and gameplay snapshots fetched
from GitHub. The standalone Node wrapper has not been executed locally.
No new Z80 gameplay was executed.

Next: compare initial room records against all 255 previously extracted
oracle results, expand complete gameplay fixtures, recover HUD and colour
attributes, and port verified components into C#.


## Checkpoint 09: masked vertical reflection and whole-world renderability

The checkpoint 08 loader and renderer initially produced 249 of 255
fresh-state room images, spanning all 38 templates. The six failures were
room IDs $41, $50, $51, $60, $86 and $EB, each containing one or more objects
with renderer flag bit 2 set (vertical reflection). Their seven affected
sprite IDs are $B1, $F1, $D9, $D2, $FD, $D3 and $F8.

[verify_vertical.py](scripts/verify_vertical.py) tests the original renderer
at $F29B with its I-register flags (bit 0 horizontal, bit 1 vertical),
three backgrounds and all four flag combinations. Tests use original
instruction bytes, sprite bytes and the bit reversal table in a sparse
64K fixture, with aligned/unclipped destination bounds. The fixture SHA-256
is f39866932ce877731e174935348d8c7a81eebcfe532db3fb3ea201b94c91d716.
The committed verifier also accepts the original-entry full RAM image.
The local sparse-fixture execution used SkoolKit 10.2 and Python 3.13.

For masked formats 0, 1 and 2 the vertical flag reverses row order inside
each bitmap/mask piece, preserving the order of the pieces themselves.
Two composite character sprites ($02 and $1D) distinguish this from
reversing the entire image. All 108 draws of the nine masked test sprites
match the original routine exactly. The six unreflected/horizontally
reflected tests of unmasked sprite $E9 also match. The six vertically
reflected unmasked tests differ by 100 destination bytes each and are
explicitly diagnostic; the revised renderer rejects that unsupported
combination rather than silently drawing a guessed image.

[vertical_validation.json](analysis/vertical_validation.json) records
114 supported comparisons with zero differences and six unsupported
diagnostic comparisons. This is not an exhaustive test of every sprite,
sub-byte shift, clipping, or mixed renderer flag combination.

The exact revised JavaScript renderer and committed room loader were
then executed on the original-entry memory image for every room ID
$01..$FF, without the player or persistent actors. Results:

- 255/255 fresh room scenes generated without an exception.
- All 38 room templates represented.
- All 255 generated upper-display bitmaps are nonempty.
- No depth-order cycle fallback was encountered in this sweep.
- All three original gameplay snapshots from checkpoint 07 still have
  zero room bitmap differences outside the fixed HUD exclusion
  (38 indicator pixels differ in each complete 168-row crop).

This is a renderability smoke test, not an original-screen comparison
for the other rooms. The detailed per-room report is
[render_sweep.json](analysis/render_sweep.json).

Reproduce with:

    python movie/scripts/verify_vertical.py
    node movie/scripts/render_sweep.js
    node movie/scripts/verify_independent_loader.js

The original-routine verifier was actually run locally on the sparse
fixture; the full-image invocation remains to be run. The JavaScript
loader and revised renderer were actually executed against the complete
remote entry image in the JavaScript environment; the standalone Node
CLI wrapper was not separately run. Direct repository downloads remain
blocked by DNS restrictions. Existing room-image evidence is retained.

Next: record-by-record verification across all rooms using the original
loader, obtain more gameplay checkpoints, finish the HUD/colour and
unsupported drawing cases, and translate the verified components to C#.

## Next implementation work

1. Structural connectivity and arrival placement are decoded; verify ordinary
   door traversal, collision and state-dependent blockers, and reconcile
   the reference map/count without treating synthetic tests as gameplay.
2. Recover runtime animation selection, anchors, clipping, sub-byte shifts and
   full scene occlusion. Verify composed rooms against reference screenshots.
3. Complete state-dependent dialogue/actions and progression; identify the
   recording item in the game flow and verify the ending through normal play.
4. Reconstruct collision, actor behaviour, inventory, combat and sound, using
   controlled reference scenarios for each system.
5. Introduce a shared C# simulation and original-graphics renderer, then an
   Android host. The required first release is the complete game; the current
   checkpoint does not meet that release milestone.
