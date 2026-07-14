# source analysis

## source format

- png: 3400×3360
- grid: 17×21
- cell: 200×160
- addressable frames: 357
- indexed transparency
- the public site script identifies the original idle, enter, leave, grin, shrug, backflip, globe, clap, beat, think, bow, praise, and swag sequences

## codex conversion

- webp: 1536×2288
- grid: 8×11
- cell: 192×208
- `spriteversionnumber: 2`
- every source frame uses the same 1.34× scale
- normal baseline: y=200
- jump frames use explicit airborne baselines
- lossless rgba webp with exact transparent rgb
- no generated or repainted frames

## choices

- idle: source frames 0 and 1
- surfing: frames 20–25, reversed within the loop and mirrored by direction
- waving: frames 255–259
- jumping: backflip frames 332, 334, 336, 338, and 343
- failed: bow frames 224–232
- waiting: shrug frames 40–47
- active work: beat frames 101–106
- review: think frames 242–247
- look directions: existing up, right, and down poses plus mirrored left poses

the source has no ground-running cycle or complete 16-direction neutral gaze loop. surfing and existing directional gestures are the closest source-authentic mappings.
