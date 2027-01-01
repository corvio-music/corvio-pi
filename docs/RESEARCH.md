# What DJs with a Raspberry Pi struggle with

Read on 1 January 2027. Reports by single people, not a survey.

| Problem | What was seen | For us |
|---|---|---|
| **Power** | [A Pi could not feed a controller](https://mixxx.org/news/2020-08-22-portable-mixxx-setup/). [A touch screen failed on the Pi's USB port](https://davidsimpson.me/2026/11/08/djm-250mk2-mixxx-dvs-raspberry-pi/) | The parts list. Later a warning on the screen |
| **Controller gone after a restart** | [A DDJ-FLX4 is not found until it is plugged in again](https://github.com/mixxxdj/mixxx/issues/16201). A powered hub helped | Look for devices again and again, not once |
| **Noise from effects** | [On ARM, two effects at once can end in full noise](https://github.com/mixxxdj/mixxx/issues/16126). Reported cause: very small numbers are not set to zero in the sound thread | Our sound thread does not set this either. [Task](https://github.com/corvio-music/corvio-pi/issues/5) |
| **Delay** | [PipeWire starts with 1024 samples, 21 ms. 256 samples, 5.3 ms, worked](https://davidsimpson.me/2026/11/08/djm-250mk2-mixxx-dvs-raspberry-pi/), after the sound thread was given priority | Measure first, then set both. [Task](https://github.com/corvio-music/corvio-pi/issues/3) |
| **Small screens** | [A skin cut down to 800 x 480 by hand](https://djtechtools.com/2020/11/05/building-a-standalone-ddj-400-with-a-raspberry-pi-and-mixxx/). [Mixxx has been asked for one](https://github.com/mixxxdj/mixxx/issues/11846) | A layout of its own. [Task](https://github.com/corvio-music/corvio-pi/issues/2) |
| **Loading songs** | [Slow while tempo and key are found](https://djtechtools.com/2020/11/05/building-a-standalone-ddj-400-with-a-raspberry-pi-and-mixxx/) on a Pi 4. [18 seconds frozen on a slow stick](https://djtechtools.com/2026/10/16/trimixxx-is-a-diy-cdj-built-on-a-raspberry-pi/), fixed later | Find them before the night, and never while drawing |
| **Heat** | [78 °C without a fan](https://audiodestrukt.com/blog/posts/cloning-an-xdj-1000.html) on a Pi 5 | A cooler in the parts list |
| **Pulling the power** | [Settings can be lost when the program is not closed](https://davidsimpson.me/2026/11/08/djm-250mk2-mixxx-dvs-raspberry-pi/) | [Task](https://github.com/corvio-music/corvio-pi/issues/6) |

## Is a Pi strong enough?

Yes, by what others measured. [OpenDeck](https://audiodestrukt.com/blog/posts/cloning-an-xdj-1000.html), in Rust like this, draws 60 pictures a second on a Pi 5 and needs about 0.6 of one of the four cores for a deck with key lock. On a Pi 4 the same sum takes about 72 % of a core. **Corvio DJ has not been measured.**

## Not found out

- Nobody has published a good measurement of the delay from key to sound in a DJ program on a Pi 5.
- How many people want this. The projects in the [readme](../README.md) have between 20 and 131 stars.
- Forums: only what search engines show.
