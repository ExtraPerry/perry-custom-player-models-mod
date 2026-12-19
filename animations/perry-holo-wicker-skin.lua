--! Fallback to factorio engineer character if assets are missing.
--! This is to prevent errors from happening when the mod is loaded without the graphics assets.
--! And to some extent future-proof the mod in case the graphics assets are removed or renamed in the future or by another mod.
local skin_animations = table.deepcopy(data.raw["character"]["character"].animations)

--* Global Skin Parameters.
local skin_scale_factor = 1
local skin_base_scale = 0.45
local skin_base_shift_x = 0
local skin_base_shift_y = -18
local skin_shadow_base_shift_x = 12
local skin_shadow_base_shift_y = 24

--* Skin Animation Sets
local animation_sets = {
    level1 = {
        idle = {
            layers = {
                {
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle.png",
                    width = 256,
                    height = 256,
                    shift = util.by_pixel(skin_base_shift_x, skin_base_shift_y),
                    scale = skin_base_scale * skin_scale_factor,
                    frame_count = 20,
                    direction_count = 8,
                    animation_speed = 6/50,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle-shadow.png",
                    width = 256,
                    height = 192,
                    shift = util.by_pixel(skin_base_shift_x + skin_shadow_base_shift_x, skin_base_shift_y + skin_shadow_base_shift_y), --? + 16 because (256 - 192) / 2 = 16 pixel difference.
                    scale = skin_base_scale * skin_scale_factor,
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
                    shift = util.by_pixel(skin_base_shift_x, skin_base_shift_y),
                    scale = skin_base_scale * skin_scale_factor,
                    frame_count = 18,
                    direction_count = 8,
                    animation_speed = 6/18,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/running-shadow.png",
                    width = 256,
                    height = 192,
                    shift = util.by_pixel(skin_base_shift_x + skin_shadow_base_shift_x, skin_base_shift_y + skin_shadow_base_shift_y), --? + 16 because (256 - 192) / 2 = 16 pixel difference.
                    scale = skin_base_scale * skin_scale_factor,
                    frame_count = 18,
                    direction_count = 8,
                    animation_speed = 6/18,
                }
            }
        },
        idle_with_gun = {
            layers = {
                {
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle-with-gun.png",
                    width = 256,
                    height = 256,
                    shift = util.by_pixel(skin_base_shift_x, skin_base_shift_y),
                    scale = skin_base_scale * skin_scale_factor,
                    frame_count = 22,
                    direction_count = 8,
                    animation_speed = 6/50,
                },
                {
                    draw_as_shadow = true,
                    filename = PERRY_CPM.IMG_PATH.PERRY_HOLO_WICKER .. "/idle-with-gun-shadow.png",
                    width = 256,
                    height = 192,
                    shift = util.by_pixel(skin_base_shift_x + skin_shadow_base_shift_x, skin_base_shift_y + skin_shadow_base_shift_y), --? + 16 because (256 - 192) / 2 = 16 pixel difference.
                    scale = skin_base_scale * skin_scale_factor,
                    frame_count = 22,
                    direction_count = 8,
                    animation_speed = 6/50,
                }
            }
        }
    }
}

--* No armor. [1]
skin_animations[1].idle = animation_sets.level1.idle
skin_animations[1].running = animation_sets.level1.running
skin_animations[1].idle_with_gun = animation_sets.level1.idle_with_gun

--* Heavy armor / Modular armor. [2]
skin_animations[2].idle = animation_sets.level1.idle
skin_animations[2].running = animation_sets.level1.running
skin_animations[2].idle_with_gun = animation_sets.level1.idle_with_gun

--* Power armor / Power armor mk-2. [3]
skin_animations[3].idle = animation_sets.level1.idle
skin_animations[3].running = animation_sets.level1.running
skin_animations[3].idle_with_gun = animation_sets.level1.idle_with_gun

--* Mech armor. [4] (Space-Age)

return skin_animations