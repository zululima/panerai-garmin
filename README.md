# Mitsuo 2

![Garmin watch face with mint hour dots, a green bird, heart rate, date, battery and steps](src/misc/simulation.png)

A watch face for Mitsuo's Garmin Instinct 3 AMOLED 50 mm, drawn after Mitsuo's own 2021 design for
a fenix 6 Pro: mint hour dots and hands, the green bird, heart rate, weekday and date, battery with
days left, and steps. In always-on mode it shows only the two hands as thin lines. The picture is
the fenix 6 Pro build in Garmin's simulator, which the face still supports. How it was made, prompt
by prompt, is in [src/PROMPTS.md](src/PROMPTS.md).

## Build

Install Garmin's SDK Manager, sign in, and download Connect IQ SDK 9.3.0 and the Instinct 3 AMOLED
50mm device in it.

Make a developer key once. Git ignores it.

```bash
openssl genrsa -out src/developer_key.pem 4096 && \
  openssl pkcs8 -topk8 -inform PEM -outform DER -in src/developer_key.pem \
  -out src/developer_key.der -nocrypt && \
  rm src/developer_key.pem
```

Build:

```bash
SDK="$(cat ~/Library/Application\ Support/Garmin/ConnectIQ/current-sdk.cfg)" && \
  "${SDK}bin/monkeyc" -d instinct3amoled50mm -f src/monkey.jungle \
  -o src/bin/MitsuoWatch2.prg -y src/developer_key.der
```

Run it in the simulator:

```bash
SDK="$(cat ~/Library/Application\ Support/Garmin/ConnectIQ/current-sdk.cfg)" && \
  ("${SDK}bin/connectiq" &) && sleep 5 && \
  "${SDK}bin/monkeydo" src/bin/MitsuoWatch2.prg instinct3amoled50mm
```

To install it, copy `src/bin/MitsuoWatch2.prg` into `GARMIN/APPS` on the watch while it is
connected over USB, then pick Mitsuo 2 in the watch's own list of watch faces.

## License

The code is free software: you can redistribute it and/or modify it under the terms of the GNU
Affero General Public License as published by the Free Software Foundation, either version 3 of
the License, or any later version. See [LICENSE](LICENSE).

The README, the images and the other files that are not code are licensed under the Creative
Commons Attribution-ShareAlike 4.0 International License. See [LICENSE-PROSE](LICENSE-PROSE).
