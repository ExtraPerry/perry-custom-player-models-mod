local skin_animations = table.deepcopy(data.raw["character"]["character"].animations)

local animation_sets = {
    level1 = {
        idle = {
            layers = {
                {
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle.png",
                    width = 256,
                    height = 256,
                    shift = util.by_pixel(0, -12),
                    scale = 0.325,
                    frame_count = 20,
                    direction_count = 8,
                    animation_speed = 6/50,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle-shadow.png",
                    width = 256,
                    height = 192,
                    shift = util.by_pixel(12, -12 + 16), --? + 16 because (256 - 192) / 2 = 16 pixel difference.
                    scale = 0.325,
                    frame_count = 20,
                    direction_count = 8,
                    animation_speed = 6/50,
                }
            }
        },
        running = {
            layers = {
                {
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/running.png",
                    width = 256,
                    height = 256,
                    shift = util.by_pixel(0, -12),
                    scale = 0.325,
                    frame_count = 18,
                    direction_count = 8,
                    animation_speed = 6/18,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/running-shadow.png",
                    width = 256,
                    height = 192,
                    shift = util.by_pixel(12, -12 + 16), --? + 16 because (256 - 192) / 2 = 16 pixel difference.
                    scale = 0.325,
                    frame_count = 18,
                    direction_count = 8,
                    animation_speed = 6/18,
                }
            }
        }
    }
}

--* No armor. [1]
skin_animations[1].idle = animation_sets.level1.idle
skin_animations[1].running = animation_sets.level1.running

--* Heavy armor / Modular armor. [2]
skin_animations[2].idle = animation_sets.level1.idle
skin_animations[2].running = animation_sets.level1.running

--* Power armor / Power armor mk-2. [3]
skin_animations[3].idle = animation_sets.level1.idle
skin_animations[3].running = animation_sets.level1.running

--* Mech armor. [1] (Space-Age)

return skin_animations