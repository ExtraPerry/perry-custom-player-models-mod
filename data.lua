PERRY_CPM = require("__CharacterModHelper__.common")("perry-custom-player-models-mod")

local LOGGING_DEFAULT = false
PERRY_CPM.is_debug = mods["_debug"] and true or LOGGING_DEFAULT

PERRY_CPM.protos = {}
PERRY_CPM.protos.perry_holo_wicker = {}
PERRY_CPM.protos.perry_holo_wicker.character = { name = "perry-holo-wicker-skin" }
PERRY_CPM.protos.perry_holo_wicker.corpse = { name = PERRY_CPM.protos.perry_holo_wicker.character.name .. "-corpse" }
PERRY_CPM.protos.perry_holo_avali = {}
PERRY_CPM.protos.perry_holo_avali.character = { name = "perry-holo-avali-skin" }
PERRY_CPM.protos.perry_holo_avali.corpse = { name = PERRY_CPM.protos.perry_holo_avali.character.name .. "-corpse" }

PERRY_CPM.IMG_PATH = {
  NOT_FOUND = PERRY_CPM.modRoot .. "/graphics/not-found",
  PERRY_HOLO_WICKER = PERRY_CPM.modRoot .. "/graphics/" .. PERRY_CPM.protos.perry_holo_wicker.character.name,
  PERRY_HOLO_AVALI = PERRY_CPM.modRoot .. "/graphics/" .. PERRY_CPM.protos.perry_holo_avali.character.name
}

--*-------------------------------------------------------------------------------------------------------
--* PERRY HOLO WICKER
--*-------------------------------------------------------------------------------------------------------
PERRY_CPM.protos.perry_holo_wicker.character.localised_name = { "entity-name." .. PERRY_CPM.protos.perry_holo_wicker.character.name }
PERRY_CPM.protos.perry_holo_wicker.character.localised_description = { "entity-description." .. PERRY_CPM.protos.perry_holo_wicker.character.name }
PERRY_CPM.protos.perry_holo_wicker.character.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/icon.png",
  --icon_mipmaps = 1,
  icon_size = 64
} }
PERRY_CPM.protos.perry_holo_wicker.character.light = {
  type = "basic",
  color = { r = 1, g = 0.5, b = 0 },
  intensity = 0.75,
  minimum_darkness = 0.3,
  size = 42
}
PERRY_CPM.protos.perry_holo_wicker.character.animations = require("animations." .. PERRY_CPM.protos.perry_holo_wicker.character.name)
PERRY_CPM.protos.perry_holo_wicker.character.character_corpse = PERRY_CPM.protos.perry_holo_wicker.corpse.name
PERRY_CPM.protos.perry_holo_wicker.character.fast_replaceable_group = "character"

PERRY_CPM.protos.perry_holo_wicker.corpse.localised_name = { "entity-name." .. PERRY_CPM.protos.perry_holo_wicker.corpse.name }
PERRY_CPM.protos.perry_holo_wicker.corpse.localised_description = { "entity-description." .. PERRY_CPM.protos.perry_holo_wicker.corpse.name }
PERRY_CPM.protos.perry_holo_wicker.corpse.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/icon.png",
  icon_mipmaps = 1,
  icon_size = 64
} }
PERRY_CPM.protos.perry_holo_wicker.corpse.pictures = {
  layers = {
    {
      filename = PERRY_CPM.IMG_PATH.NOT_FOUND .. "/corpse.png",
      frame_count = 1,
      width = 216,
      height = 264,
      scale = 1
    }
  }
}

--*-------------------------------------------------------------------------------------------------------
--* PERRY HOLO AVALI
--*-------------------------------------------------------------------------------------------------------
PERRY_CPM.protos.perry_holo_avali.character.localised_name = { "entity-name." .. PERRY_CPM.protos.perry_holo_avali.character.name }
PERRY_CPM.protos.perry_holo_avali.character.localised_description = { "entity-description." .. PERRY_CPM.protos.perry_holo_avali.character.name }
PERRY_CPM.protos.perry_holo_avali.character.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_AVALI .. "/icon.png",
  --icon_mipmaps = 1,
  icon_size = 64
} }
PERRY_CPM.protos.perry_holo_avali.character.light = {
  type = "basic",
  color = { r = 1, g = 0.5, b = 0 },
  intensity = 0.75,
  minimum_darkness = 0.3,
  size = 42
}
PERRY_CPM.protos.perry_holo_avali.character.animations = require("animations." .. PERRY_CPM.protos.perry_holo_avali.character.name)
PERRY_CPM.protos.perry_holo_avali.character.character_corpse = PERRY_CPM.protos.perry_holo_avali.corpse.name
PERRY_CPM.protos.perry_holo_avali.character.fast_replaceable_group = "character"

PERRY_CPM.protos.perry_holo_avali.corpse.localised_name = { "entity-name." .. PERRY_CPM.protos.perry_holo_avali.corpse.name }
PERRY_CPM.protos.perry_holo_avali.corpse.localised_description = { "entity-description." .. PERRY_CPM.protos.perry_holo_avali.corpse.name }
PERRY_CPM.protos.perry_holo_avali.corpse.icons = { {
  icon = PERRY_CPM.IMG_PATH.PERRY_HOLO_AVALI .. "/icon.png",
  icon_mipmaps = 1,
  icon_size = 64
} }
PERRY_CPM.protos.perry_holo_avali.corpse.pictures = {
  layers = {
    {
      filename = PERRY_CPM.IMG_PATH.NOT_FOUND .. "/corpse.png",
      frame_count = 1,
      width = 216,
      height = 264,
      scale = 1
    }
  }
}

CharModHelper.create_prototypes(PERRY_CPM.protos.perry_holo_wicker)
CharModHelper.create_prototypes(PERRY_CPM.protos.perry_holo_avali)
