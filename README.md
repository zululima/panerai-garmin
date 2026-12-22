# Mitsuo 2

<img src="src/misc/simulation.png" width="200" alt="Garmin watch face with mint hour dots, a green bird, heart rate, date, battery and steps">

A watch face for Mitsuo's Garmin Instinct 3 AMOLED 50 mm, drawn after Mitsuo's own 2021 design for
a fenix 6 Pro, which it still supports: mint hour dots and hands, the green bird, heart rate,
weekday and date, battery with days left, and steps. In always-on mode it shows only the two hands
as thin lines. The picture is the fenix 6 Pro build in Garmin's simulator. How it was made, prompt
by prompt, is in [src/PROMPTS.md](src/PROMPTS.md).

To install it, [set up the tools](src/docs/development.md) once, [build it](src/CLAUDE.md) and copy
`src/bin/MitsuoWatch2.prg` into `GARMIN/APPS` on the watch while it is connected over USB. Then
pick Mitsuo 2 in the watch's own list of watch faces.

Code `AGPL-3.0-or-later` ([LICENSE](LICENSE)), the rest `CC-BY-SA-4.0`
([LICENSE-PROSE](LICENSE-PROSE)).
