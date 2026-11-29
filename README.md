# remake

Recreating **Movie (Imagine, 1986)** for Android, using the English ZX Spectrum
48K version as the reference.

1. A complete Android game with the original graphics and behaviour.
2. Updated graphics using the same recovered game rules and content.

**Current stage: all 255 fresh room scenes render; two rooms verified against three saved gameplay states; independent room loading, verified data extraction,
connectivity, room arrival and selected mechanics primitives.
No Android APK has been built yet.**

The first checkpoint contains original game images, playable snapshots,
labelled Z80 disassembly, extracted room records and font graphics, execution
maps, validation results and scripts to reproduce the analysis.

Checkpoint 02 adds 208 decoded sprite entries, five runtime doorway variants,
763 room-object placements, 1,476 doorway records, the 128-entry conversation
dictionary and all 57 stored replies. Extracted behaviour is compared with the
original Z80 routines; full gameplay reconstruction remains in progress.

Checkpoint 03 accounts for all 255 non-placeholder IDs in a connected graph
with 269 reciprocal links, including 25 open-boundary links and 244 doorway
links. Structural connectivity does not establish ordinary gameplay reachability
or reconcile the published 199-room count.

Checkpoint 04 verifies 19,161 exit-metadata and 19,161 arrival-position
cases across all 538 directed structural links. Normal traversal and collision
remain unverified.

Checkpoint 05 validates 17,908 isolated collision, projection, depth and animation
primitive comparisons; full game-loop behaviour remains under investigation.

Checkpoint 06 independently reconstructs room $96 from runtime object and
sprite data, with zero differences across 42,624 non-indicator pixels.
The remaining 38 upper-display differences are a movement indicator.

Checkpoint 07 verifies displayed-state composition in rooms $96 and $97
across three saved gameplay states. The room $97 fixture exposes a pending
animation update between logical and displayed state.

Checkpoint 08 expands all 255 non-placeholder room IDs directly from packed
original data and reconstructs the rooms in three gameplay fixtures with
zero non-HUD pixel differences. Player poses are supplied explicitly.

Checkpoint 09 recovers masked vertical reflection and renders all 255
fresh room IDs across 38 templates without exceptions. Original-screen
equivalence is still limited to the three gameplay fixtures.

- [Whole-world renderability sweep](movie/analysis/render_sweep.json)
- [Vertical reflection validation](movie/analysis/vertical_validation.json)
- [Independent room loader](movie/scripts/load_room.js)
- [Loader validation](movie/analysis/independent_loader/validation.json)
- [Multi-state render validation](movie/analysis/render_suite/validation.json)
- [Second room render](movie/analysis/render_suite/room_97_displayed.png)
- [First independent room render](movie/analysis/render_room_96/rendered.png)
- [Room rendering validation](movie/analysis/render_room_96/validation.json)
- [Mechanics validation](movie/analysis/mechanics_validation.json)
- [Arrival inventory](movie/analysis/arrival.csv)
- [Arrival validation](movie/analysis/arrival_validation.json)
- [World connectivity inventory](movie/analysis/connectivity.csv)
- [Connectivity validation](movie/analysis/connectivity_validation.json)
- [Project instructions and playable snapshot](movie/README.md)
- [Verified findings and outstanding work](movie/FINDINGS.md)
- [Z80 assembly](movie/disassembly/movie.asm)
- [Recovered room index](movie/analysis/room_index.csv)
- [Original font atlas](movie/assets/font_atlas.png)
- [Sprite previews](movie/assets/sprites/contact_sheet_01.png)
- [Decoded world](movie/analysis/world.json)
- [Conversation dictionary, replies and dispatch tables](movie/analysis/dialogue.json)
- [Source provenance](movie/SOURCES.md)
- [Earlier research and Android development brief](docs/INITIAL_RESEARCH.md)

The repository was populated at the owner's request, including the original
reference files. Attribution and original-content provenance are recorded in
the project notes. No licence for third-party game content is implied.

Development is intended to use C# where practical. Android build work has not
started; no GitHub Actions workflows or cloud builds are configured here.
