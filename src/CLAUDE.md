# Mitsuo 2

A Connect IQ watch face in Monkey C. [docs/development.md](docs/development.md) holds what a person
sets up once: Java, Garmin's SDK, the device files and the developer key. Everything but `README.md`
and the licences is in `src/`, and the commands run from the repository's root.

## Commands

Build:

```bash
SDK="$(cat ~/Library/Application\ Support/Garmin/ConnectIQ/current-sdk.cfg)" && \
  "${SDK}bin/monkeyc" -d instinct3amoled50mm -f src/monkey.jungle \
  -o src/bin/MitsuoWatch2.prg -y src/developer_key.der
```

Run it in the simulator, which opens a window:

```bash
SDK="$(cat ~/Library/Application\ Support/Garmin/ConnectIQ/current-sdk.cfg)" && \
  ("${SDK}bin/connectiq" &) && sleep 5 && \
  "${SDK}bin/monkeydo" src/bin/MitsuoWatch2.prg instinct3amoled50mm
```

`src/manifest.xml` names a second product, `fenix6pro`: put it in place of `instinct3amoled50mm`
in both commands.

## Rules

- Positions and sizes in `src/source/MitsuoWatch2View.mc` are pixels of the fenix 6 Pro's 260 px
  screen, scaled when drawn. One measured on the Instinct 3's 416 px screen is multiplied by
  260 / 416 first.
- `src/PROMPTS.md` is written by hand, oldest prompt first, never by a script. A change to the face
  adds its prompts at the end in the same commit.
