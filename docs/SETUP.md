# Set it up

**Nobody has done these steps on a real Pi yet.** They come from the research and from a build tested on ARM computers. If a step is wrong, [say so](https://github.com/corvio-music/corvio-pi/issues/new?template=tried.yml).

## Parts

| Part | Take | Why |
|---|---|---|
| Raspberry Pi | **Pi 5, 4 GB** | Each song is kept in memory unpacked, about 120 MB for five minutes. A Pi 4 may be enough, and is not tried |
| Power | **The official 27 W supply** | With a weaker one a Pi 5 gives all USB ports together 600 mA instead of 1.6 A. Controllers then drop out |
| Cooling | Active cooler | Another DJ program [reached 78 °C](https://audiodestrukt.com/blog/posts/cloning-an-xdj-1000.html) without a fan |
| Card | 32 GB or more, class A2, or an SSD | Slow cards make songs load slowly |
| Screen | 7 inches or more, at least 1024 x 600. Touch | The program does not fit 800 x 480 [yet](https://github.com/corvio-music/corvio-pi/issues/2) |
| Controller | One with its own sound card and **its own power supply** | Main sound and headphones from one device. Small ones without a power supply need a powered USB hub |

Give the screen its own power too. In [one build](https://davidsimpson.me/2026/11/08/djm-250mk2-mixxx-dvs-raspberry-pi/) the touch part stopped working when the Pi powered it.

No controller yet? The whole keyboard works, and a controller drawn on the screen.

## Steps

1. Write **Raspberry Pi OS (64-bit)** with desktop, based on Debian 13 (Trixie), to the card with [Raspberry Pi Imager](https://www.raspberrypi.com/software/).
2. Start the Pi, and plug in the controller and the screen.
3. Get the program. There is no release until someone has tried it on a Pi, so take the newest test build: open the last green [Build](https://github.com/corvio-music/corvio-pi/actions/workflows/build.yml) (GitHub asks you to sign in), download `corvio-dj-pi-arm64`, and unpack it:

   ```sh
   unzip corvio-dj-pi-arm64.zip
   sha256sum -c corvio-dj-pi-arm64.tar.gz.sha256
   mkdir corvio-dj && tar -C corvio-dj -xzf corvio-dj-pi-arm64.tar.gz
   sudo apt install libasound2t64 libxkbcommon0 libxkbcommon-x11-0 libwayland-client0 mesa-vulkan-drivers xdg-desktop-portal
   ./corvio-dj/corvio-dj
   ```

   Once there is a release, [install.sh](../install.sh) does all of this. `--start` also opens it with the desktop, `--remove` takes it away.
4. Add your music folder in the Library.
5. In Settings, Sound, choose the controller for the speakers and for the headphones.

## When something is wrong

| What you see | Try |
|---|---|
| The controller is missing after a restart | Unplug it and plug it in again. For good: a powered USB hub. That [helped](https://github.com/mixxxdj/mixxx/issues/16201) someone with a DDJ-FLX4 |
| A lightning sign on the screen | The power supply is too weak |
| Crackling | Close other programs and the browser. Turn Wi-Fi off. Then [tell us](https://github.com/corvio-music/corvio-pi/issues/3): this is the next big thing to work on |
| It gets slow after a while | Heat. `vcgencmd measure_temp` shows it; above 80 °C the Pi slows itself down |
| Everything is slow to draw | `vulkaninfo --summary` (from `vulkan-tools`) should name V3D, not llvmpipe |
