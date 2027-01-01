# Corvio Pi

**A DJ deck from a Raspberry Pi: no laptop.** A Pi 5, a small touch screen, any MIDI controller, and [Corvio DJ](https://github.com/corvio-music/corvio-dj), free and open source.

> **Just started, 1 January 2027.** Corvio DJ builds, and passes its tests, on ARM computers with the Pi's system (Debian 13). It is usable at 1024 x 600, and too crowded at 800 x 480.
> Nobody has run it on a real Pi yet. If you have one, [be the first](https://github.com/corvio-music/corvio-pi/issues/1).

![Two decks and a mixer at 1024 x 600, one with a song and its words under the wave](docs/screen-1024x600.png)

*Drawn on an ARM computer at GitHub, at the size of a 7 inch screen. Not a photo of a Pi.*

[Set it up](docs/SETUP.md) · [Parts to buy](docs/SETUP.md#parts) · [Help build it](CONTRIBUTING.md) · [What Pi DJs struggle with](docs/RESEARCH.md)

## Why

A player for DJs that needs no laptop costs hundreds or thousands. A Raspberry Pi can do that work, and people have shown it. But they each fight the same things alone: the wrong power supply, a controller that is gone after a restart, a screen too small for the program, sound that crackles.

The aim here is one setup that works the first time:

1. Write one image to an SD card, and the Pi starts as a DJ deck.
2. Plug in a controller, and it works.
3. Pull the power, and nothing breaks.

None of the three is there yet. The [plan](#plan) says what comes first.

## Which one should I use today?

To play this weekend, take one of these. They run on real Pis now.

| Project | What it is | Licence |
|---|---|---|
| [StandaloneMixxx](https://github.com/ghztomash/StandaloneMixxx) | Mixxx on a Pi 4 or 5 with a touch screen and a DDJ-FLX controller, one command to install | None stated |
| [OpenDeck](https://github.com/audiodestrukt/freedj-3000) | One deck that works like a CDJ-3000 and joins real ones over the network | GPL 2 |
| [TriMixxx](https://github.com/usr-ein/TriMixxx) | A whole CDJ built by hand, with its own circuit boards, running Mixxx | GPL 3 |
| [PiDeck](https://magazine.raspberrypi.com/articles/pideck-raspberry-pi-dj-turntable) | Real turntables with control records | Uses xwax, GPL |

What this one wants to add: two decks and a mixer on one small screen, **mixing by words** (songs that sing the same words find each other), and a program and setup you may use as you like (MIT).

## Plan

| Step | Done when |
|---|---|
| Builds and is tested on ARM | The [Build](https://github.com/corvio-music/corvio-pi/actions/workflows/build.yml) check is green |
| [Runs on a real Pi 5](https://github.com/corvio-music/corvio-pi/issues/1) | Two songs play for an hour without a crackle |
| [Fits 800 x 480 and 1024 x 600](https://github.com/corvio-music/corvio-pi/issues/2) | Every key can be hit with a finger |
| [Controllers are there after a restart](https://github.com/corvio-music/corvio-pi/issues/4) | Ten restarts in a row |
| [An image for the SD card](https://github.com/corvio-music/corvio-pi/issues/7) | From card to music in ten minutes |
| [Pull the power, nothing breaks](https://github.com/corvio-music/corvio-pi/issues/6) | Fifty times while it plays |
| [Songs from a USB stick, and rekordbox sticks](https://github.com/corvio-music/corvio-pi/issues/8) | Plug in, and play |
| [Knobs and keys of your own](https://github.com/corvio-music/corvio-pi/issues/9) | A plan for a small controller anyone can build |

## What is in here

| | |
|---|---|
| [install.sh](install.sh) | Installs Corvio DJ on a Pi, for one user, and takes it away again |
| [build.yml](.github/workflows/build.yml) | Builds and tests the program for the Pi |
| [docs](docs) | Setup, parts, research |

The program itself is in [corvio-dj](https://github.com/corvio-music/corvio-dj). It plays files you own. Nothing from Spotify or YouTube.

## Talk

**sumbass3** on Discord, or [an issue](https://github.com/corvio-music/corvio-pi/issues/new/choose). Say which Pi, screen and controller you have.

[MIT](LICENSE). Raspberry Pi is a trademark of Raspberry Pi Ltd. This project is not theirs, and not from any maker of DJ gear.
