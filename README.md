# Dead Shift • City Siege

Command a city under attack from all four sides. Survive 25 waves and 17,000 zombies, then choose **Go Endless** to see how long your city can hold. A king attacks every fifth wave. Built with [Blood](https://github.com/anomalyco/blood), WebAssembly and Canvas.

![Wave 25 with an airstrike and the Deathlord approaching HQ](docs/siege.png)

## Play

[Download Dead Shift.html](https://github.com/rogertinsley/deadshift/raw/refs/heads/main/Dead%20Shift.html) and open the saved file in a desktop browser. It runs offline. For iPad, use the local server below and play in landscape.

Tap **Take Command** or press Enter. Your turrets fire automatically. Hold and drag to aim ricochets from HQ. Switch to the cannon for direct bombardment. Select another command from the bottom bar, then tap its target. After a strike, repair or upgrade you return to your selected weapon.

| Key | Command | Effect |
| --- | --- | --- |
| 6 | Ricochet | Bank shots off walls and bounce between enemies |
| 1 | Cannon | Fire continuously wherever you hold |
| 2 | Airstrike | Sweep five explosions across the target |
| 3 | Warhead | Detonate a huge blast. Kills recharge it |
| 4 | Upgrade | Boost a turret up to level 6 for $70–190 per upgrade |
| 5 | Repair | Restore up to 150 HP or rebuild a fallen district for $40 |
| L | Orbital laser | From wave 6, tap the credit counter to sweep the city for $200 |

Tap the pause icon or press P to pause. Tap SFX or press M to toggle sound. Purple brutes explode when killed, so target them inside crowds. Your own explosions spare your buildings.

## Chain shots and fuse cores

Land **12 ricochet hits** with no more than 1.35 seconds between hits to trigger **four seconds of multiball**. Keep firing to launch three shots at once. Aim along a crowded street so the first impact can redirect the shot into another zombie. Your longest chain appears on pause and at the end of the run.

Choose a core after wave one. After wave two, add a second core to lock in a fusion for the run. Tap a card or press 1–3. The order of the cores doesn't matter.

| Cores | Fusion | Effect |
| --- | --- | --- |
| Ember + Volt | Plasma | Lightning arcs detonate |
| Ember + Frost | Comet | Explosive shots split on first impact |
| Frost + Volt | Hailstorm | Lightning freezes nearby enemies and repeat hits shatter them |
| Ember + Ember | Supernova | Every third hit from the same ball makes a bigger blast |
| Volt + Volt | Storm | Lightning jumps to up to three more zombies |
| Frost + Frost | Glacier | Freeze a group and split into ice shards |

![Fusion options after picking Ember](docs/fusion.png)

## Build your arsenal

Every third wave offers a choice of upgrades while there are still ranks available. Tap a card or press 1–3. Each upgrade stacks up to three times and lasts for the run.

- **Heavy Shells** increases cannon damage and radius. **Tesla Grid** chains turret shots through nearby zombies.
- **Frostbite** slows surviving enemies after a warhead. **Aftershock** surrounds the detonation with extra blasts.
- **Gunship** automatically bombs clusters. **Bunkers** adds 100 maximum HP to every building per rank.

![Choosing an upgrade after a wave](docs/upgrades.png)

Watch the highlighted edge during a breach. Ranged spitters arrive in wave 6 and armored zombies join in wave 12. Kings drain buildings across the city if left alive. Save a warhead or laser for their arrival.

## Checkpoints

When browser storage is available, the game saves the start of each wave locally. **Resume** restores your buildings, credits, kills, charge, cores and perks. Saves from before ricochets were added receive core choices on the next two wave clears that do not offer a city upgrade or end the campaign. **Retry Wave** uses the same checkpoint after defeat. **New Game** replaces it. Return in the same browser at the same address to continue.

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
