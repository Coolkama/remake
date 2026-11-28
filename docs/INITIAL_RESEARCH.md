> Historical research brief, prepared before the executable analysis. See `../movie/FINDINGS.md` for current verified status.

# Movie: Android recreation research and development brief

Prepared for Trevor Kelleher · 28 November 2026

**The proposed project is feasible, with recovery of the original behaviour as its main uncertainty.** Build a complete Android recreation using the ZX Spectrum graphics first, then add an upgraded graphics set to the same game. This brief records research and a proposed implementation route; an Android game has not yet been built or tested.

The working reference is the English ZX Spectrum 48K release. This is an assumption based on the request, rather than a decision to combine assets or behaviour from different platforms. The intended use is personal, offline play. The Samsung Galaxy S25 Ultra is the proposed first test device.

| Delivery | Required result |
| --- | --- |
| Version 1 | A complete, installable Android game, playable from a new game through the original ending, with the original Spectrum artwork and faithfully reconstructed gameplay. |
| Version 2 | The same completed game with upgraded graphics. Existing game rules, content and saves should carry forward. |

**The game is Movie, also styled M.O.V.I.E., published by Imagine in 1986.** The development team included Duško Dimitrijević, Mario Mandić and artist Dragoljub Anđelković. The developer interview describes the Spectrum game and subsequent Amstrad work. [1, 3]

| Platform | Evidence and relevance |
| --- | --- |
| ZX Spectrum 48K | Original release documented by the preservation catalogue and contemporary manual. Recommended reference for this project. [1, 2] |
| Amstrad CPC | Contemporary version confirmed by the developer interview and release catalogue. Useful for comparison, with its differences documented separately. [3, 4] |
| Amstrad PCW | Later HabiSoft adaptation reported in December 2022. Its author describes porting from the Spectrum version. This is a useful reverse-engineering lead. [7, 8] |

**Its scope extends well beyond walking through isometric rooms.** Jack Marlow must retrieve a recording from Bugs Malloy and return to his office. Tanya can help; her identical sister Vanya misleads him. The original instructions describe dialogue passwords, requests for objects, bribery and protecting the guide. They also provide directional and rotational movement, an optional obstacle-avoidance setting called IQ, and separate exploration and task scores. [2]

The contemporary CRASH review reports **199 rooms**, random starting locations for the sisters, movable furniture, throwable objects, limited ammunition and fatal combat. It also describes animated scenery. The room count is a published figure, not yet a count independently recovered from the program. These details make state persistence and repeated playthroughs central to verification. [5]

The developer recalls fitting dialogue text, an input dictionary and recognition logic into roughly 500 bytes. The practical implication is to recover the original deterministic conversation rules. Introducing generated dialogue would require a separate design decision because puzzle outcomes depend on what the game recognises. [3]

**Several useful research materials have been located and checked.** Availability in an archive establishes a research source; it does not establish that the original development source code has been released.

| Material | Research status | How it helps |
| --- | --- | --- |
| Original instructions | Read the archived text. [2] | Establishes intended objectives, controls and options. |
| Spectrum TAP package | Downloaded and inspected. It contains `MOVIE.TAP`, `INFO/MOVIE.TXT` and `SCRSHOT/MOVIE.SCR`. [12] | Provides a candidate executable baseline for analysis. |
| TAP structure | All six blocks parsed successfully and passed their XOR checksum checks. Headers include `MOVIE`, `MOVIE-SCR$` and `MOVIE-CODE`. | Confirms basic container integrity, not that the game has been play-tested or that its code is unmodified. |
| Original-release TZX | Listed by the archive; not downloaded or compared in this research. [1] | Cross-check the TAP against the original tape release before fixing the reference build. |
| Screenshot map | Downloaded and visually inspected the map credited to Pavero, 2007. It shows room layouts and marks the start and cassette locations. [13] | A substantial visual reference; room connections and conditions still require checking against execution. |
| Other maps | Several additional maps are catalogued. [1] | Resolve ambiguities and cross-check coverage. |
| RZX recording | Downloaded `movie.rzx`; its file signature identifies RZX version 0.12. The archive credits Fil and notes rollback. Playback has not yet been run. [6, 14] | A repeatable reference recording once validated. |
| Walkthrough video | Located the archive's Movie walkthrough page. The full video has not been watched. [6] | Helps identify milestone events and the ending. |
| Design documents | Downloaded the ZIP and inspected all four JPEG scans: `gaga_0028.jpg` through `gaga_0031.jpg`. [15] | Handwritten art and presentation notes, including a doorway sketch. The archive contains no code files. |
| PCW conversion write-up | Located the author's technical article and retrieved indexed excerpts; direct page retrieval returned HTTP 403. [8] | The excerpts describe locating graphics and hardware-access routines with emulator breakpoints. Full technical details remain to be checked. |
| Source code or complete disassembly | No verified public Movie source release, complete annotated disassembly or reusable modern remake was found in the searches performed. The SkoolKit disassembly directory does not list Movie. [11] | Plan for reverse engineering. This is a search finding, not proof that no source survives. |

The four design scans are particularly useful for avoiding a false assumption: their title suggests a large design package, but they are historical art correspondence rather than a specification of every room or puzzle. The released program must remain the authority where draft ideas and actual behaviour differ.

**For the two requested versions together, a native recreation is the strongest route.** The following comparison is an engineering assessment, not a claim that one of these implementations already exists.

| Route | Version 1 implications | Version 2 implications |
| --- | --- | --- |
| Android app embedding a Spectrum emulator | Likely the quickest route to the complete original, once the game image, controls, audio and device lifecycle are validated. | The emulator normally produces a finished pixel screen. Replacing individual characters and scenery requires game-specific hooks or further reconstruction. |
| Native game with recovered data and rules | More initial work to reconstruct and verify behaviour, but offers direct control of touch input and rendering. | Stable asset identifiers allow improved art to replace original sprites without rewriting game logic. Recommended. |
| Original machine code with custom rendering hooks | Can preserve some original logic while replacing hardware-specific output. | Potentially effective, but requires reliable knowledge of memory, drawing calls and state. Treat as a fallback after initial analysis. |

An emulator remains valuable as the reference implementation, even if the delivered APK is native. It provides observable behaviour against which the new game can be checked.

**C# with MonoGame is the proposed implementation stack.** MonoGame's official documentation provides an Android target and a separate DesktopGL target, allowing the same game logic to run on a desktop during investigation. [9] This fits Trevor's C# experience and the need for precise 2D rendering. The recommendation is provisional until a minimal Android build validates the chosen framework, .NET workload and device combination.

Godot is another possible engine. Its current stable documentation permits C# Android export but still labels that support experimental. [10] Its scene editor could be helpful for extensive visual work, but MonoGame offers a straightforward foundation for this particular reconstruction. Updated isometric sprites do not require switching to a 3D engine.

**The implementation should separate game state from its presentation from the beginning.** The following components and names are proposed, not extracted from the original code.

| Component | Responsibility |
| --- | --- |
| `Movie.Core` | Deterministic simulation, room transitions, interactions, character state and puzzle progression. No dependency on Android views or texture dimensions. |
| `Movie.Data` | Room records, exits, object definitions, dialogue tables and asset identifiers recovered from the reference release. |
| `Movie.Renderer` | Isometric projection, drawing order, occlusion, animation frames, palette handling and interface drawing. |
| `Movie.Android` | Touch input, Android keyboard integration, audio focus, application lifecycle, storage and APK packaging. |
| `Movie.Desktop` | Inspection tools, room and state viewers, reproducible scenarios and comparison with the reference game. |
| Asset packs | Original sprites first; upgraded sprites later, both mapped to the same logical entities. |

Keep collision bounds, interaction ranges, animation timing and object positions in logical game units. An enlarged image must not silently enlarge a doorway, change a throwing arc or move the point where a character stands. Where screen overlap depends on object height and volume, verify ordering explicitly rather than assuming sorting by vertical screen position is sufficient.

**Recovery should produce reusable data and documented behaviour.** The first development work should proceed in this order:

1. **Establish the reference executable.** Compare the downloaded TAP with an original-release TZX, record checksums, load it in a suitable emulator and confirm a clean new-game state. Record any differences or modifications.
2. **Validate the existing recording.** Replay the RZX, document whether it reaches the ending, and record significant checkpoints. Rollback means it is not evidence of an unaided continuous attempt. It is also not coverage of every room, random state or failure condition.
3. **Recover the world structure.** Identify room records, exit connections, initial placements, persistent state and any unused entries. Reconcile these with the screenshot maps and the published room count.
4. **Recover the graphics.** Identify sprite and scenery data, transparency or masking rules, palettes, animation tables, fonts and interface graphics. Export source-resolution images with stable identifiers and provenance. Some decoded output may depend on runtime routines rather than a flat bitmap table.
5. **Recover gameplay rules.** Trace input handling, interactions, character decisions, randomisation, dialogue matching and progression conditions. Preserve measured behaviour in small, readable C# routines and data tables.
6. **Recover sound behaviour.** Identify sound triggers and reproduce or capture the effects with reference timing. Establish actual behaviour in the executable before treating a reviewer's description as a complete audio inventory.

SkoolKit is a suitable analysis tool. Its official documentation describes tape-to-snapshot conversion, RZX playback and execution maps, snapshot disassembly, and PNG extraction from screen or graphics data. These tools help investigate the binary; they do not automatically produce a faithful C# port. [16]

Screenshot cropping alone will not recover hidden pixels, every animation frame or collision data. Conversely, disassembling every byte without separating code from data does not establish what the program does. Use execution traces, memory inspection and direct gameplay together.

**Version 1 should be delivered through internal milestones with a complete game as the acceptance target.** A small playable area is useful during construction, but it does not satisfy the requested first version.

| Milestone | Concrete evidence of completion |
| --- | --- |
| Reference and extraction | Reproducible reference setup, validated recording, asset catalogue, room inventory and a list of remaining unknowns. |
| Android foundation | Signed APK installs and launches on the S25 Ultra; touch, text entry, sound, background/resume and persistent storage work. |
| Representative gameplay | Original artwork renders accurately in representative rooms, including overlaps, movement, interactions and transitions. |
| Complete content | Every reachable original location and every required progression path is implemented; missing behaviour is tracked explicitly until resolved. |
| Version 1 acceptance | A fresh Android game reaches the original ending using ordinary controls. Scenario checks cover branches and failure conditions beyond that single route. |

For the original presentation, use a 256 × 192 logical screen and crisp nearest-neighbour scaling. Verify exact colours, animation frames and placement against the chosen reference. Landscape is the proposed phone layout, with touch controls placed outside the original playfield where space permits. Preserve the image proportions and keep controls clear of system bars and the camera cut-out.

Mobile additions should support play without changing puzzle answers: accessible action selection, a usable text-entry overlay, pause/resume and local saves. Whether typing pauses the world should be established from the original and any intentional mobile difference recorded. Tap-to-walk would introduce new navigation behaviour, so directional controls are the safer initial proposal.

Use the same Android package identity and signing key for subsequent builds so updates can install over the existing app. Save data should include a schema version and stable entity identifiers, with migrations for later changes. Builds should use the existing local/self-hosted workflow if this project is subsequently placed in Trevor's development repositories; this research has not selected or modified a repository.

**Acceptance needs observable checks rather than a general claim of faithfulness.**

- Compare representative screenshots at the original resolution, including occlusion, room colours, interface elements and animation states.
- Check all reachable room transitions and confirm that revisiting a location preserves the correct state.
- Exercise recognised and unrecognised dialogue inputs, state-dependent responses and progression gates against the original.
- Compare representative combat and object-interaction sequences, including failures and timing-sensitive cases.
- Run deterministic native scenarios with recorded seeds, then perform ordinary fresh games with varied initial states.
- Verify that saving and loading preserves progression, object state and character state, including after application restart.
- Complete a normal Android playthrough without debug teleports or forced progression flags.
- Check actual device behaviour when the keyboard opens, audio focus changes, the application is backgrounded and a newer APK is installed.

An RZX recording describes original-machine execution and input. It cannot simply be handed to a new C# simulation as an equivalent input script. Native comparison scenarios will need explicit logical commands, matched initial conditions and carefully aligned checkpoints.

**Version 2 can then concentrate on the art.** Begin with one representative room and the main character to establish the look. A sensible initial proposal is higher-resolution isometric sprites retaining the noir setting, camera angle and recognisable silhouettes. Full 3D would be a separate scope decision.

| Asset concern | Required preparation for the upgrade |
| --- | --- |
| Character animation | Match directions, actions, frame timing and ground-contact anchors. |
| Scenery | Preserve logical footprints, door openings, interaction points and overlap behaviour. |
| Interface | Preserve game-state meanings while improving readability. |
| Effects and lighting | Keep effects cosmetic unless gameplay changes are explicitly requested. |
| Save compatibility | Reuse entity and room identifiers; graphics selection must not reset progress. |
| Fidelity comparison | Retain the original art pack so either presentation can run the same saved scenario. |

Generated concept artwork could help choose a style later. Production sprites would still need consistent perspective, transparency, dimensions, anchors and complete animation sets. Enlarging screenshots alone would not supply those assets.

**The remaining uncertainty is concentrated in the executable.** Exact sprite formats, room and object tables, the full dialogue vocabulary, randomisation, timing, collision rules and ending conditions have not been decoded. The downloaded game has not yet been run here. Android performance and framework compatibility have not been measured. A firm development estimate should follow the reference-and-extraction milestone, when the amount of recoverable data and remaining reconstruction is known.

The recommended next development deliverable is therefore an executable reference setup plus a verified asset/world inventory, followed by the first Android integration build. The first requested release remains the complete original-graphics game.

**Sources and reproducibility notes.** Links were checked on 28 November 2026. Original manuals, contemporary reporting, developer testimony and official tool documentation take precedence over later summaries. The PCW article is explicitly marked as only partly retrievable.

1. [World of Spectrum Classic: Movie catalogue and files](https://worldofspectrum.net/item/0003300/).
2. [Movie: archived original Spectrum instructions](https://worldofspectrum.net/pub/sinclair/games-info/m/Movie.txt).
3. [The Making of Movie: developer interview, republished by its author](https://www.wizwords.net/movie).
4. [MobyGames: Movie release catalogue](https://www.mobygames.com/game/23767/movie/). Platform metadata was available in indexed search results; direct retrieval returned HTTP 403.
5. [CRASH issue 26, March 1986: Movie review](https://www.crashonline.org.uk/26/movie.htm).
6. [RZX Archive: Movie entry](https://www.rzxarchive.co.uk/m.php#movie) and [Movie walkthrough page](https://www.rzxarchive.co.uk/videos/movie.php).
7. [Club de Aventuras AD: December 2022 PCW port announcement](https://caad.club/movie-portada-a-amstrad-pcw-por-habisoft/).
8. [HabiSoft: Portando desde Spectrum](https://habisoft.com/irmia/comentarios.asp?id=366). Author's technical account; indexed excerpts inspected, direct retrieval blocked.
9. [MonoGame: supported platforms](https://docs.monogame.net/articles/getting_started/platforms.html).
10. [Godot: exporting for Android](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html).
11. [SkoolKit: disassembly directory](https://skoolkit.ca/links/). Also searched the web for Movie source/disassembly/remakes and GitHub repositories for Movie with Spectrum/disassembly terms; no relevant source repository was verified.
12. [Spectrum Computing: Movie TAP package](https://spectrumcomputing.co.uk/pub/sinclair/games/m/Movie.tap.zip).
13. [Spectrum Computing: Pavero screenshot map](https://spectrumcomputing.co.uk/pub/sinclair/games-maps/m/Movie_5.png).
14. [RZX Archive: Movie recording](https://www.rzxarchive.co.uk/m/movie.rzx).
15. [Spectrum Computing: Movie design documents](https://spectrumcomputing.co.uk/pub/sinclair/games-extras/Movie_DesignDocuments.zip).
16. [SkoolKit: official command documentation](https://skoolkit.ca/docs/skoolkit/commands.html).

| Download checked | Size in bytes | SHA-256 |
| --- | ---: | --- |
| `Movie.tap.zip` | 38,653 | `55e01cb0ec00c5e05b2cf4d7ed882c77b23157b8ab56c305f4608638cab48473` |
| `MOVIE.TAP` inside that ZIP | 48,594 | `1da1b281e28057eac9da5df4dd383e50675ed48bba5da9bdfbe0e12f6bb20968` |
| `movie.rzx` | 157,240 | `f1e06bed85625e4f046cb4d85e427a24753037cca5dfe8501c1a36d13c9e0116` |
| `Movie_5.png` | 412,333 | `a918cfc71fcbe08d26a9ced62e822a257d1fb9713fbf8f8fb6d44f9209f47618` |

These fingerprints identify the downloaded research inputs. They do not certify authenticity, a completed playthrough, or behavioural equivalence to a future remake.
