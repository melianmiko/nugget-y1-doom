# DOOM for `nugget-y1` (Innioasis Y1 Linux firmware)

How-to:
1. Download `doom.zip` from [release](https://github.com/melianmiko/nugget-y1-doom/releases/tag/v0), extract `.doom` dir to your sdcard;
2. Go to `System` -> `System settings` -> `Launch`, select `Rescan software`;
3. Run `Doom` from same launch menu (sadly, name is lowercase).

To re-enter game, only step 3 is necessary. If you wanna play real DOOM, replace `.doom/doom.wad` with your legally obtained `doom.wad` for DOOM version 1.9.

## Controls
- `Menu` (Up), left-right and wheel - movement;
- `Play` (Down) - use item / open door / etc;
- `Select` (Center) - fire;
- Hold `Menu` + `Select` - pause;
- Hold `Menu` + `Play` (2 sec) - exit.

## Building
Do `make`. Some dependencies may be required, figure it out from github actions.

## Reference
Huge thanks to all following projects and their developers:
- [norocoral/nugget-y1](https://github.com/norocoral/nugget-y1) - custom FW that made this possible;
- [maximevince/fbDOOM](https://github.com/maximevince/fbDOOM) - playable framebuffer DOOM.

## Notice

This project was vibecoded in two hours. Don't expect too much.
