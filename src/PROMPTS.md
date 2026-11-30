# How Mitsuo 2 was made

Mitsuo 2 is a watch face for Mitsuo's Garmin Instinct 3. Mitsuo drew it in 2021, after the Panerai
Luminor, and wrote that it would look like this "if Akira has the energy to make it"
([the blog post](https://mitsuosanblog.blogspot.com/2021/06/garmin-kellolle-oma-taulu.html)).
Akira made it on 30 November 2026 in one Claude Code session on a MacBook, running Claude Opus 5.5
at xhigh effort. Below are the prompts Akira typed about the face, as typed and numbered as in the
session, and what came of them. Pasted pictures and addresses are described in square brackets, and
Finnish prompts have an English translation under them.

## Finding where to start

**1.**
> garmin

One word ran a prompt file that a session on Akira's Linux desktop had written the day before. It
asked to find the first face Akira made for Mitsuo, read which watch Mitsuo has, ask Akira what the
new face should show, build it in Garmin's simulator, and copy it onto the watch over RustDesk.
Claude Code found the first face on GitHub, [MitsuoWatch](https://github.com/zululima/MitsuoWatch)
from April 2023, built for a fenix 6 Pro, and asked what the new face should show.

## Picking the look

**2.**
> a. [a photo of Mitsuo's 2021 design, and a link to Akira's Garmin repositories on GitHub]

Akira picked option a, keeping the look of the first face, and the photo showed what that look was:
mint hour dots, two bars at 12 and one at 6, mint hands, a green bird, heart rate, the date and the
battery. Claude Code planned to add a step count and asked to install Garmin's SDK Manager.

**3.**
> Yes, install it

Garmin's SDK Manager went on from Homebrew and Akira signed in. Claude Code drew the face in Monkey
C, measuring every position and size from the photo, traced the bird into a polygon and checked the
face in the simulator at 10:08, the time in the photo.
([a8598f6](https://github.com/zululima/panerai-garmin/commit/a8598f6))

## Publishing

**4.**
> looks right. lets push to zululima/[the address of the PaneraiGarminWatchFace repository] but
> rename it panerai-garmin

The 2021 repository became panerai-garmin. Its two old commits stay in the history under a merge,
and the code got the AGPL licence and the rest CC BY-SA.
([b9cd59d](https://github.com/zululima/panerai-garmin/commit/b9cd59d),
[5682103](https://github.com/zululima/panerai-garmin/commit/5682103))

**5.**
> maybe put the stuff again in src etc and only leave github speciifc things in root. [a rule for
> future projects left out]

**8.**
> misc is not inside src. nor is gitignore. also should README.md be README

Everything moved under `src/`, leaving `README.md` and the licences at the root. The README keeps
its `.md` so GitHub shows it as formatted text.
([fc55cc4](https://github.com/zululima/panerai-garmin/commit/fc55cc4),
[cbade81](https://github.com/zululima/panerai-garmin/commit/cbade81))

## Onto the watch

**7.**
> the watch is plugged in now

Through a RustDesk terminal on Mitsuo's PC, the watch named itself an Instinct 3 AMOLED 50mm, not
the fenix 6 Pro of 2023. Claude Code rebuilt the face for its 416-pixel colour screen, added an
always-on mode that shows only two thin hands, sent the file over RustDesk and copied it into the
watch's `GARMIN/Apps`. ([85e65c1](https://github.com/zululima/panerai-garmin/commit/85e65c1))

## Getting the hands right

**9.**
> also hour hand should be shorter than it is now

**10.**
> also hands should have white borders

The hour hand had reached as far as in the photo; it now stopped well short of the hour dots, and
the hands' grey borders turned white.
([91cf3a3](https://github.com/zululima/panerai-garmin/commit/91cf3a3))

**11.**
> [the address of Mitsuo's 2021 blog post] viisarin kiinnike kuulemma liian ohuet. minuuttiviisari
> vähän liian pitkä kuulemma myös.

*Mitsuo says the hands' fastenings are too thin, and the minute hand a little too long as well.*

The blog post held Mitsuo's original drawings, so the necks that join the hands to the hub took the
width they have there, and the minute hand now ends at the hour dots.
([d95333f](https://github.com/zululima/panerai-garmin/commit/d95333f))

**12.**
> this thing takes over the whole mac. next time ask if its ok to start the task. also bring back to
> this session so that i know i can continue working

**13.**
> Yes, raise it

Copying onto the watch means typing into RustDesk with simulated key presses, which takes the Mac
over. From here on Claude Code asked before each simulator run or copy, and brought its session back
to the front afterwards.

**14.**
> "vielä vähän tuntti viisari pitemppi. ja keski akselin ulko reuna on paksu tai keskella
> valkoinen kuva."

*Mitsuo: the hour hand still a little longer, and the hub's outer rim thick, or white in the
middle.*

**15.**
> Kyllä, avaa

*Yes, open it.*

The hour hand grew, and the hub became a white disk with a thin grey ring and a black dot, as in
Mitsuo's drawing. ([827bbc0](https://github.com/zululima/panerai-garmin/commit/827bbc0))

**16.**
> next time maybe just give firefox address? also why is are the two lines so scuffed and not
> straight? in the 12 and 6. also whats wrong with the heart symbol? not enough pixels to make it
> look exactly the same as dad did it

**17.**
> Yes, open it

**18.**
> Yes, go ahead

The watch had pixels enough; the drawing was at fault. The bars at 12 and 6 had their round ends
drawn apart from their straight middles, and they now come out as one shape each. The heart had been
two circles and a triangle, and it is now an outline matched to the heart in Mitsuo's drawing.
([3f5cc07](https://github.com/zululima/panerai-garmin/commit/3f5cc07),
[11b2839](https://github.com/zululima/panerai-garmin/commit/11b2839))

## The last copy

**19.**
> plugged in. also why no question prompt here

**20.**
> Yes, copy it

The final version went onto Mitsuo's watch the same way as before.

**21.**
> seems good. could we get a PROMPTS.md to src that would be more human readable version on how the
> project was made with prompts

This file.
