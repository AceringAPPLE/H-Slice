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

This is the template scaffold only. No charts, audio, character assets, stages, or week definitions have been added yet. The template's binary `pack.png` icon is not included in this GitHub import and can be added later.
