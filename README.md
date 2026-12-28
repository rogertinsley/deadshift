# Dead Shift • City Siege

Command a city under attack from all four sides. Keep HQ standing through five waves, destroy 2,000 zombies and bring down the crowned king. Built with [Blood](https://github.com/anomalyco/blood), WebAssembly and Canvas.

![Wave five with an airstrike over the port and a horde approaching the city](docs/siege.png)

## Play

[Download Dead Shift.html](https://github.com/rogertinsley/deadshift/raw/refs/heads/main/Dead%20Shift.html) and open the saved file in a desktop browser. It runs offline. For iPad, use the local server below and play in landscape.

Tap **Take Command** or press Enter. Your turrets fire automatically. Hold and drag over a horde to shell it with the cannon. Select another command from the bottom bar, then tap its target. After each successful command you return to the cannon.

| Key | Command | Effect |
| --- | --- | --- |
| 1 | Cannon | Fire continuously wherever you hold |
| 2 | Airstrike | Sweep five explosions across the target |
| 3 | Warhead | Detonate a huge blast. Kills recharge it |
| 4 | Upgrade | Raise a turret to level 2 for $70 or level 3 for $100 |
| 5 | Repair | Restore up to 150 HP or rebuild a fallen district for $40 |

Tap the pause icon or press P to pause. Tap SFX or press M to toggle sound. Purple brutes explode when killed, so target them inside crowds. Your own explosions spare your buildings.

## Run the city

The port shortens airstrike cooldowns, power keeps turrets firing quickly, the bank earns extra credits from kills and the med bay gradually heals surviving buildings. You lose a district's benefit when it falls. Rebuild it to restore service. If HQ falls, the siege ends.

![Dead Shift City Siege title screen](docs/title.png)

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

- [main.blood](main.blood) defines waves, enemy stats, speed, blast range checks, damage, repairs, turret costs and reload times and native tests.
- [game.html](game.html) handles the simulation loop, input, rendering, sound and effects.
- [build.sh](build.sh) runs tests, checks and lint, compiles the Blood module and embeds it in `Dead Shift.html`.

See [AGENTS.md](AGENTS.md) for the development and testing workflow. The bundled [Blood installer](https://github.com/anomalyco/blood/blob/7cc7a124636b7b9cccf887a5d717dc2b81079a32/tools/install/install.sh) is distributed under [Anomaly's MIT license](docs/Blood-LICENSE.txt).
