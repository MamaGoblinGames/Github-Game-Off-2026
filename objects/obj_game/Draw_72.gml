if global.light_redraw and not paused {
    
    // Adjust surface size or recreate as needed
    var surface_width = ceil(camera_get_view_width(view_camera[0])*global.shadow_res_scale)
    var surface_height = ceil(camera_get_view_height(view_camera[0])*global.shadow_res_scale)
    if surface_exists(global.lighting_surface) and surface_get_width(global.lighting_surface) != surface_width
        surface_free(global.lighting_surface)
    if not surface_exists(global.lighting_surface) {
        global.lighting_surface = surface_create(
            surface_width,
            surface_height
        )
        buffer_delete(global.lighting_buffer)
        global.lighting_buffer = buffer_create(surface_width * surface_height * 4 * global.shadow_res_scale, buffer_fixed, 1)
    }
    
    // Clear surface for everything else to draw to
    surface_set_target(global.lighting_surface)
    draw_clear_alpha(0, 0)
    surface_reset_target()
}