# Bone Bow

A mod for Mount & Blade II: Bannerlord. It adds the Bone Longbow, a hand-made endgame bow that is better than every bow of the unmodded game. There are two versions: one for the unmodded game and one for Realistic Battle Mod.

- **Download:** [Nexus Mods](https://www.nexusmods.com/mountandblade2bannerlord/mods/13967)
- **Game version:** 1.5.8
- **Required:** nothing. The RBM version is made for [Realistic Battle Mod](https://www.nexusmods.com/mountandblade2bannerlord/mods/791)

## Features

All features are described on the [Nexus page](https://www.nexusmods.com/mountandblade2bannerlord/mods/13967).

## Building

There is no code to compile. This puts both versions together in the folder `dist`:

```
powershell -ExecutionPolicy Bypass -File Build.ps1
```

With `-Install` it also copies them into the game folder named in the environment variable `BANNERLORD_GAME_DIR`.

## License

MIT, see [LICENSE.txt](_Module/LICENSE.txt).
