local skin_animations = table.deepcopy(data.raw["character"]["character"].animations)

local animation_sets = {
    level1 = {
        idle = {
            layers = {
                {
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle.png",
                    width = 512,
                    height = 512,
                    shift = util.by_pixel(0, -24),
                    scale = 0.3,
                    frame_count = 1,
                    direction_count = 8,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle-shadow.png",
                    width = 512,
                    height = 512,
                    shift = util.by_pixel(0, -24),
                    scale = 0.3,
                    frame_count = 1,
                    direction_count = 8,
                }
            }
        }
    }
}

skin_animations[1].idle = animation_sets.level1.idle
skin_animations[1].running = animation_sets.level1.idle

return skin_animations