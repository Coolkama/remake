# remake

Recreating **Movie (Imagine, 1986)** for Android, using the English ZX Spectrum
48K version as the reference.

1. A complete Android game with the original graphics and behaviour.
2. Updated graphics using the same recovered game rules and content.

**Current stage: verified graphics, room-content and dialogue extraction. No
Android APK has been built yet.**

The first checkpoint contains original game images, playable snapshots,
labelled Z80 disassembly, extracted room records and font graphics, execution
maps, validation results and scripts to reproduce the analysis.

Checkpoint 02 adds 208 decoded sprite entries, five runtime doorway variants,
763 room-object placements, 1,476 doorway records, the 128-entry conversation
dictionary and all 57 stored replies. Extracted behaviour is compared with the
original Z80 routines; full gameplay reconstruction remains in progress.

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
