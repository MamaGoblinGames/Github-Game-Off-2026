// Must be placed above any light objects for this to work

// Lighting frame skip
global.lighting_frame = ++global.lighting_frame mod global.light_update_interval
global.light_redraw = not global.lighting_frame

// Adjust surface size or recreate as needed
var surface_width = ceil(camera_get_view_width(view_camera[0])*global.shadow_res_scale)
var surface_height = ceil(camera_get_view_height(view_camera[0])*global.shadow_res_scale)
if surface_exists(global.lighting_surface) and surface_get_width(global.lighting_surface) != surface_width
    surface_free(global.lighting_surface)
if not surface_exists(global.lighting_surface)
    global.lighting_surface = surface_create(
        surface_width,
        surface_height
    )

// Update lighting buffer
buffer_get_surface(global.lighting_buffer, global.lighting_surface, 0)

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