# Perry Custom Player Models

A [Factorio](https://factorio.com/) mod made by **ExtraPerry** that adds custom character models for myself and a few of my friends.

## Overview

This mod is a personal collection of custom player character skins. It relies on
[CharacterModHelper](https://mods.factorio.com/mod/CharacterModHelper) to register each character (and its
matching corpse) so the models can be selected in-game.

### Included characters

- **Perry Holo Wicker** — A synth-wicker hybrid.
- **Perry Holo Avali** — A synth-avali hybrid.

### Requirements

- Factorio `2.0` or later (`base >= 2.0`)
- [CharacterModHelper](https://mods.factorio.com/mod/CharacterModHelper) (required)



### Recommended

- [minime](https://mods.factorio.com/mod/minime) — recommended for the best in-game character selection experience.



### Optional dependencies

- [Space Age](https://factorio.com/buy) (`space-age`)



## Installation

1. Make sure the required dependency, [CharacterModHelper](https://mods.factorio.com/mod/CharacterModHelper),
  is installed.
2. Install [minime](https://mods.factorio.com/mod/minime) (recommended) for easier character selection in-game.
3. Place this mod's folder (or its packaged `.zip`) inside your Factorio `mods` directory.
4. Enable **Perry Custom Player Models** from the in-game mod menu and restart Factorio.



## Development

It is recommended to use the following VS Code extensions while working on this project:

- [Lua Language Server (](https://marketplace.visualstudio.com/items?itemName=sumneko.lua)`sumneko.lua`[)](https://marketplace.visualstudio.com/items?itemName=sumneko.lua) —
provides Lua diagnostics, autocompletion, and type checking.
- [Factorio Modding Tool Kit (](https://marketplace.visualstudio.com/items?itemName=justarandomgeek.factoriomod-debug)`justarandomgeek.factoriomod-debug`[)](https://marketplace.visualstudio.com/items?itemName=justarandomgeek.factoriomod-debug) —
provides debugging, JSON/locale validation, and Factorio-specific language server support.

The workspace already ships a `.vscode/settings.json` that wires the Lua language server up to the Factorio
type definitions bundled with the Factorio Modding Tool Kit.

For assembling sprite there is [sprite_sheet_maker](https://www.finalparsec.com/tools/sprite_sheet_maker).

### Project structure


| Path                   | Purpose                                                      |
| ---------------------- | ------------------------------------------------------------ |
| `info.json`            | Mod metadata and dependencies.                               |
| `data.lua`             | Defines the character and corpse prototypes for each model.  |
| `data-final-fixes.lua` | Validates the registered prototypes via CharacterModHelper.  |
| `settings-updates.lua` | Registers the characters with CharSelect when it is present. |
| `animations/`          | Per-character animation definitions.                         |
| `graphics/`            | Character sprites, icons, and corpse graphics.               |
| `locale/`              | Localised names and descriptions (English and French).       |




## License & Usage

You are free to reuse this mod for yourself. However:

- **You may not publicly redistribute my own character assets.**
- If you want to redistribute a modified version of this mod, it must be released under **your own name**, keep
the **original credits**, and use **your own characters** instead of mine.
- It is fine to use another mod that modifies or overrides this one during mod load-up.



## Credits

- **ExtraPerry** — mod author and character models.

