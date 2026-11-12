// Must be placed above any light objects for this to work

// Lighting frame skip
global.lighting_frame = ++global.lighting_frame mod global.light_update_interval
global.light_redraw = not global.lighting_frame

shader_set(shd_add_color) // Shader for base shadow color
gpu_set_tex_filter(global.soft_shadows) // Linear interp
shader_set_uniform_f(ShadowColour, // Shadow color for shader
    global.shadow_color.r,
    global.shadow_color.g,
    global.shadow_color.b,
    global.shadow_color.a)
gpu_set_blendmode_ext(bm_dest_colour, bm_zero) // Multiply
draw_surface_stretched(global.lighting_surface,
    camera_get_view_x(view_camera[0]),
    camera_get_view_y(view_camera[0]),
    camera_get_view_width(view_camera[0]),
    camera_get_view_height(view_camera[0]))

// Reset render settings
gpu_set_blendmode(bm_normal)
gpu_set_tex_filter(false)
shader_reset()

// Reset wall change flag
global.walls_changed = false