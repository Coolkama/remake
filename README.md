# remake

Recreating **Movie (Imagine, 1986)** for Android, using the English ZX Spectrum
48K version as the reference.

1. A complete Android game with the original graphics and behaviour.
2. Updated graphics using the same recovered game rules and content.

**Current stage: executable reference and initial reverse engineering. No
Android APK has been built yet.**

The first checkpoint contains original game images, playable snapshots,
labelled Z80 disassembly, extracted room records and font graphics, execution
maps, validation results and scripts to reproduce the analysis.

- [Project instructions and playable snapshot](movie/README.md)
- [Verified findings and outstanding work](movie/FINDINGS.md)
- [Z80 assembly](movie/disassembly/movie.asm)
- [Recovered room index](movie/analysis/room_index.csv)
- [Original font atlas](movie/assets/font_atlas.png)
- [Source provenance](movie/SOURCES.md)
- [Earlier research and Android development brief](docs/INITIAL_RESEARCH.md)

The repository was populated at the owner's request, including the original
reference files. Attribution and original-content provenance are recorded in
the project notes. No licence for third-party game content is implied.

Development is intended to use C# where practical. Android build work has not
started; no GitHub Actions workflows or cloud builds are configured here.
