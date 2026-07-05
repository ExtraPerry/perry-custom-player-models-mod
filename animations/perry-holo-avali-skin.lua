local skin_animations = table.deepcopy(data.raw["character"]["character"].animations)

local animation_sets = {
    level1 = {
        idle = {
            filename = PERRY_CPM.IMG_PATH.NOT_FOUND .. "/idle.png",
            width = 216,
            height = 264,
            shift = util.by_pixel(0, -24),
            scale = 0.3,
            frame_count = 1,
        }
    }
}

skin_animations[1].idle = animation_sets.level1.idle

return skin_animations