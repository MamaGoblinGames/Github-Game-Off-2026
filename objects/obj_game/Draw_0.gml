// Must be placed above any light objects for this to work
gpu_set_blendmode_ext(bm_dest_colour, bm_zero) // Multiply
draw_surface(global.lighting_surface, 0, 0)
gpu_set_blendmode(bm_normal)