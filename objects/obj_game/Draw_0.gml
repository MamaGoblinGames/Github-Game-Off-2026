// Must be placed above any light objects for this to work
shader_set(shd_add_color)
shader_set_uniform_f(ShadowColour, global.shadow_color.r, global.shadow_color.g, global.shadow_color.b, global.shadow_color.a)
gpu_set_blendmode_ext(bm_dest_colour, bm_zero) // Multiply
draw_surface(global.lighting_surface, 0, 0)
gpu_set_blendmode(bm_normal)
shader_reset()