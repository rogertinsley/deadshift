# Working on Dead Shift

## Project layout

- Edit `main.blood` for combat rules and wave generation. Keep the exported `ds_*` signatures in sync with their JavaScript callers and the FFI allowance in `package.blood`.
- Edit `game.html` for the browser loop, drawing, input and audio. Keep exactly one `WASM_DATA` placeholder. Preserve offline play and both desktop and tablet controls.
- Generate `Dead Shift.html` with `build.sh`. Commit the refreshed HTML alongside source edits. The intermediate `core.wasm` is ignored.
- Keep `serve.py` restricted to the packaged game. Avoid publishing machine-specific addresses, local QR codes and sandbox logs.

## Build and verify

Use the Docker Sandboxes shell workspace described in README.md. Run commands from the repository root. For Blood language changes, read the [Blood skill](https://github.com/anomalyco/blood/blob/7cc7a124636b7b9cccf887a5d717dc2b81079a32/skills/blood/SKILL.md) and check the installed toolchain with `sbx exec blood-horde blood --version`. This project targets 0.0.26.

1. Add or update tests in `main.blood` when changing gameplay rules. Run `sbx exec blood-horde sh build.sh` for tests, type checking, lint and WebAssembly packaging.
2. Open the generated file offline. Verify start, cannon drag, airstrikes, warheads, turret upgrades, repairs, pause and restart. Check the browser console for errors.
3. For touch changes, test landscape mode with target selection and sustained cannon fire. Test ricochet wall bounces, 12-hit multiball, fusion choices after waves one and two, and switching back to the cannon. Check that releasing a finger or switching tabs stops continuous fire. Load a legacy save without cores as well as a current save with a fusion.
4. For wave or scoring changes, verify chain explosions count each kill once, a king appears every fifth wave and wave 25 ends at 17,000 kills. Test district destruction, rebuilding, HQ defeat, perk selection, the orbital laser, checkpoint recovery and entry into endless mode at wave 26. Update the menu and README if the total changes.

The vendored `install.sh` comes from upstream Blood. Keep its source reference and license in sync when updating it.
