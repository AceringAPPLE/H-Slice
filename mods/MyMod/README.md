# MyMod

A seven-song mod folder based on the supplied `modTemplate.zip`.

## Planned songs
- Main songs: `song-1`, `song-2`, `song-3`, `song-4`
- Secret songs: `secret-1`, `secret-2`, `secret-3`

Song titles and the overall theme remain undecided.

## Template layout
- `pack.json`: mod metadata copied from the supplied template and named MyMod.
- `data/<song-id>/`: chart data.
- `songs/<song-id>/`: song audio; the supplied template says each song folder should contain `Inst.ogg` and `Voices.ogg`.
- `registry/`: playable-character, album, and freeplay-style data.
- `characters/`, `images/`, `stages/`, `weeks/`, `scripts/`, `shaders/`, `custom_events/`, and `custom_notetypes/`: corresponding mod assets and definitions.
- `music/`: additional music loaded by scripts, not the week's song tracks.

## Installed character
- `rip`: character definition in `characters/rip.json`; Sparrow atlas metadata in `images/characters/rip.xml`; the matching `images/characters/rip.png` spritesheet still needs to be added. The character currently uses the built-in `face` health icon because no custom icon was included.

This remains a scaffold: no charts, audio, stages, or week definitions have been added yet. The template's binary `pack.png` icon is not included in this GitHub import and can be added later.

## Installed characters
- `rip`: definition at `characters/rip.json`; atlas metadata at `images/characters/rip.xml`; upload `images/characters/rip.png` from the Rip Sparrow ZIP.
- `happy`: definition at `characters/happy.json`; atlas metadata at `images/characters/happy.xml`; upload `images/characters/happy.png` from the Happy Sparrow ZIP.

Happy contains 22 frames across 10 poses: idle, four sing directions, Success, and four directional Dodge poses. The additional poses are included as named animations, but triggering them may require chart events or scripting supported by the engine.
