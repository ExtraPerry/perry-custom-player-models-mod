local prototype = {}

--* Define Prototype Names
prototype.character = { name = "perry-holo-wicker-skin" }
prototype.corpse = { name = prototype.character.name .. "-corpse" }

--! Make sure to initiate this before you call any of the graphics paths, otherwise it will be nil and cause errors.
PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER = PERRY_CPM.modRoot .. "/graphics/" .. prototype.character.name

--* Character Body
prototype.character.localised_name = { "entity-name." .. prototype.character.name }
prototype.character.localised_description = { "entity-description." .. prototype.character.name }
prototype.character.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/icon.png",
  --icon_mipmaps = 1,
  icon_size = 64
} }
prototype.character.animations = require("animations." .. prototype.character.name)
prototype.character.character_corpse = prototype.corpse.name
prototype.character.fast_replaceable_group = "character"

--* Character Corpse
prototype.corpse.localised_name = { "entity-name." .. prototype.corpse.name }
prototype.corpse.localised_description = { "entity-description." .. prototype.corpse.name }
prototype.corpse.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/icon.png",
  icon_mipmaps = 1,
  icon_size = 64
} }
prototype.corpse.pictures = {
  layers = {
    {
      filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/icon.png",
      frame_count = 1,
      width = 128,
      height = 128,
      scale = 1
    }
  }
}

return prototype