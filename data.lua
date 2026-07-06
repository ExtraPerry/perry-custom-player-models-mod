PERRY_CPM = require("__CharacterModHelper__.common")("perry-custom-player-models-mod")

local LOGGING_DEFAULT = false
PERRY_CPM.is_debug = mods["_debug"] and true or LOGGING_DEFAULT

PERRY_CPM.IMG_PATH = {
  NOT_FOUND = PERRY_CPM.modRoot .. "/graphics/not-found",
}

PERRY_CPM.protos = {}
PERRY_CPM.protos.perry_holo_wicker = require("characters.perry-holo-wicker-skin")
PERRY_CPM.protos.perry_holo_avali = require("characters.perry-holo-avali-skin")

CharModHelper.create_prototypes(PERRY_CPM.protos.perry_holo_wicker)
CharModHelper.create_prototypes(PERRY_CPM.protos.perry_holo_avali)
