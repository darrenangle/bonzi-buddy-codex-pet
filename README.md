# bonzi buddy codex pet

bonzi as a local codex pet. the art comes from the public bonziworld purple agent sheet. no generated replacement art.

![preview](preview.png)

## install

macos or linux:

```sh
./install.sh
```

or do it manually:

```sh
mkdir -p "${CODEX_HOME:-$HOME/.codex}/pets/bonzi"
cp pet.json spritesheet.webp "${CODEX_HOME:-$HOME/.codex}/pets/bonzi/"
```

then:

1. restart codex, or open settings → pets and select refresh
2. select bonzi
3. run `/pet` to wake him

## instructions for an llm

install this repo's existing pet. do not regenerate the art.

1. copy `pet.json` and `spritesheet.webp` to `${CODEX_HOME:-$HOME/.codex}/pets/bonzi/`
2. preserve both filenames and the manifest fields
3. verify the installed image is 1536×2288, rgba, and uses an 8×11 grid
4. tell the user to refresh pets or restart codex, select bonzi, then run `/pet`

writing outside the current workspace may require user approval.

## animation map

each cell is 192×208. unused cells stay transparent.

| row | state | used cells |
| ---: | --- | ---: |
| 0 | idle + neutral fallback | 0–6 |
| 1 | surfing right | 0–7 |
| 2 | surfing left | 0–7 |
| 3 | waving | 0–3 |
| 4 | jumping / backflip | 0–4 |
| 5 | failed | 0–7 |
| 6 | waiting | 0–5 |
| 7 | active work | 0–5 |
| 8 | review / thinking | 0–5 |
| 9 | look 000° through 157.5° | 0–7 |
| 10 | look 180° through 337.5° | 0–7 |

`docs/source-frame-map.json` records every source frame, mirror flag, rendered size, and cell position.

## alter an animation

keep the canvas, grid, alpha, row order, used cell counts, and `spriteVersionNumber: 2` unchanged.

use source frames from the original 3400×3360 sheet. crop a 200×160 source cell, scale it consistently, center it in a 192×208 codex cell, and keep the normal baseline near y=200. only jump frames should move vertically. mirror directional art when needed.

after editing:

1. clear rgb values under fully transparent pixels
2. save lossless rgba webp
3. check all unused cells are empty
4. reinstall and test every state at normal pet size

## use codex to change it

open this repo in codex and use a prompt like:

```text
inspect readme.md, spritesheet.webp, and docs/source-frame-map.json. use the bundled hatch-pet workflow. change only <state or row>. preserve the authentic bonzi source art, identity, 1.34x scale, baseline, v2 dimensions, transparency, and every other row. validate the final atlas and install it locally as bonzi.
```

for a new pet, open settings → pets → create your own pet. codex installs the hatch-pet skill and opens a task for the description.

## source

- art: https://bonziworldofficial.neocities.org/img/agents/purple.png
- original animation declarations: https://bonziworldofficial.neocities.org/script.js
- adaptation notes: [docs/analysis.md](docs/analysis.md)

the artwork belongs to its original owners. this repo makes no ownership claim and includes no license grant for that art.
