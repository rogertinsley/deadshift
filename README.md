# Dead Shift

Survive five waves, clear 320 undead and take down the crowned king. Dead Shift is a pixel-art arena shooter built with [Blood](https://github.com/anomalyco/blood), WebAssembly and Canvas. It runs offline in a single HTML file.

![Dead Shift title screen with a survivor surrounded by zombies](docs/title.png)

## Play

[Download Dead Shift.html](https://github.com/rogertinsley/deadshift/raw/refs/heads/main/Dead%20Shift.html) and open the saved file in a desktop browser. Click **Start Shift** or press Enter. For iPad, use the local server below and play in landscape.

| Action | Keyboard and mouse | iPad |
| --- | --- | --- |
| Move | WASD or arrow keys | Drag on the left |
| Shoot | Auto-fire or hold the mouse button to aim | Auto-fire |
| Dash | Space | Tap Dash |
| Blast | E | Tap Blast |
| Pause or resume | P or Escape | Tap Ⅱ, then tap to resume |
| Toggle sound | M | Device volume |

Purple brutes explode when they die. Lure a crowd around one before taking it down. Dodge the pink circles, grab cyan pickups for rapid fire and collect red crosses to heal. Each cleared wave restores up to 20 HP. Waves two and four add extra shots.

## Play over Wi-Fi

Clone this repo and run the following from its root on a computer with Python 3.

```sh
python3 serve.py
```

Open `http://localhost:8787/` on that computer. On an iPad connected to the same Wi-Fi, open `http://<computer-LAN-IP>:8787/` in Safari, replacing the placeholder with the computer's local IP address. Keep the computer awake. The server listens on all interfaces and serves only the packaged game. Use a trusted network and press Ctrl+C to stop it.

## Build with Docker Sandboxes

The playable file is checked in. To change the game, sign in with `sbx login` and run these commands from the repository root.

```sh
sbx create --name blood-horde shell "$PWD"
sbx exec blood-horde sh setup.sh
sbx exec blood-horde sh build.sh
```

Setup targets the Debian shell sandbox. It installs Clang and LLD if needed and installs Blood 0.0.26 if Blood is absent. For an existing sandbox, repeat just the build command after edits. With Blood 0.0.26, Clang, wasm-ld and Python 3 already available, you can also run `sh build.sh` directly.

To serve from the sandbox instead of running Python on the host, replace the example address with your computer's LAN address and run the following once per port binding.

```sh
sbx port publish blood-horde 192.0.2.1:8787:8787
sbx exec blood-horde python3 serve.py
```

## Source

- [main.blood](main.blood) defines waves, enemy stats, movement, hit detection, damage, base scoring and native tests.
- [game.html](game.html) handles the simulation loop, input, rendering, sound and effects.
- [build.sh](build.sh) runs tests, checks and lint, compiles the Blood module and embeds it in `Dead Shift.html`.

See [AGENTS.md](AGENTS.md) for the development and testing workflow. The bundled [Blood installer](https://github.com/anomalyco/blood/blob/7cc7a124636b7b9cccf887a5d717dc2b81079a32/tools/install/install.sh) is distributed under [Anomaly's MIT license](docs/Blood-LICENSE.txt).
