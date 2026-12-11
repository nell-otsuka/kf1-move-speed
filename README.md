# Movement Speed (Verdite 1 mod)

Faster walking, a run button, and no delay when you start and stop.

A mod for [Verdite 1](https://github.com/verdite-project/verdite1), the PC port of King's Field (Japan, 1994). It needs
Verdite 1 0.4.1 or newer. It is plain Lua, so it is not tied to one system, but it has only been tried on Windows.

## Install

1. Download the zip from [Releases](../../releases/latest).
2. In the game, press F1, then **Mods**, **Open mods folder**, and unzip it there, so that you have
   `mods/kf1-move-speed/mod.json`. **Install mod...** in the settings takes the zip as it is.
3. Turn it on under F1, **Mods**. The game does not need a restart.

## Settings

- **Walk Speed**: 1x (original) to 3x, 1.5x by default.
- **Run Speed**: 1x to 3x, 2.25x by default, while the Run button is held (Shift, or the left stick's click).
- **No Delay**: on by default. Walking, strafing, and turning or looking with keys start and stop at once. Off, they
  build up and run out as in the original.

Changes take effect at once. Being slowed by an enemy still slows you. Like every mod, it is off in coop.

## How it works

The speeds are the game's own walking limit, raised through `kf.play.top_speed`, so the head bob follows. The original
reaches full speed over 4 updates and takes up to 8 to stop, about 0.27 and 0.53 seconds at 15 updates a second. No
Delay sets each speed to where it is going just before the player's update.

A key still waits for the game's next update, and one pressed or let go right before it can cost one partial step. A
controller's stick sets its walking speed itself, and is only stopped by the mod; for the look, use the game's own
setting. No Delay has been tested with a keyboard, not with a controller.

## Making a release

GitHub Actions checks the script on every push. A tag that matches `mod.json`'s version, such as `v1.1.0`, also
publishes the zip.

Made with the help of Claude.
