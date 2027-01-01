# Help build Corvio Pi

You need no code for the first two rows, and no Pi for some of the others.

| Task | You need | About |
|---|---|---|
| [Try it on a real Pi](https://github.com/corvio-music/corvio-pi/issues/1) | A Pi 5 or 4 | An hour |
| [Show your setup](https://github.com/corvio-music/corvio-pi/issues/new?template=tried.yml) | Any DJ setup with a Pi | Minutes |
| [A layout for small screens](https://github.com/corvio-music/corvio-pi/issues/2) | Rust. No Pi | A few days |
| [Measure and shorten the delay](https://github.com/corvio-music/corvio-pi/issues/3) | Rust, a Pi, a sound card | A week |
| [Find controllers again](https://github.com/corvio-music/corvio-pi/issues/4) | Rust, a controller | A day or two |
| [No noise from effects on ARM](https://github.com/corvio-music/corvio-pi/issues/5) | Rust. No Pi | A day |
| [Pull the power, nothing breaks](https://github.com/corvio-music/corvio-pi/issues/6) | A Pi | A few days |
| [An image for the SD card](https://github.com/corvio-music/corvio-pi/issues/7) | Linux. A Pi to try it | A week |
| [USB sticks](https://github.com/corvio-music/corvio-pi/issues/8) | Rust | A week or more |
| [Knobs and keys of your own](https://github.com/corvio-music/corvio-pi/issues/9) | A soldering iron, a Pico | As long as you like |

Say in the issue that you are on it. Questions: there, or **sumbass3** on Discord.

## Where things go

- **The program** is in [corvio-dj](https://github.com/pranavshantagiri/corvio-dj): decks, screens, sound. Its [guide](https://github.com/pranavshantagiri/corvio-dj/blob/main/CONTRIBUTING.md) says where to look.
- **Everything around it** is here: setup, builds, images, parts, cases, circuit boards.

## Build it on a Pi

```sh
sudo apt install git build-essential pkg-config cmake libasound2-dev libxkbcommon-dev libwayland-dev libx11-dev libxcb1-dev
curl https://sh.rustup.rs | sh
git clone https://github.com/pranavshantagiri/corvio-dj && cd corvio-dj
cargo run --release -p corvio-dj
```

It takes long, and with 4 GB it may run out of memory: then add `-j 2`.

No Pi? Run the [Build](.github/workflows/build.yml) in your own fork: Actions, Build, Run workflow. It takes any branch of corvio-dj, tests it on ARM, and gives you pictures of the small screens.

## What a change needs

- One thing per pull request. The title says what is different for the person using it.
- Say what you tried it on, and what you could not try.
- Your own work. This is MIT: learn from Mixxx, xwax and OpenDeck, but copy nothing from them. They are GPL.
- Scripts ask before they change the system, can be run twice, and can be undone.
- Nothing that gets round copy protection, and no firmware of other makers.
