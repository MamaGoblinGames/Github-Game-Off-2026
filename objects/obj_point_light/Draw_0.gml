if not paused {

    // Burnout effect
    if do_burnout {
        radius -= burnout_rate / game_get_speed(gamespeed_fps)
        burnout_rate = burnout_rate + burnout_rate_rate
    }
    
    // Cull outside screen bounds
    var cam = view_camera[0]
    var cam_left = camera_get_view_x(cam)
    var cam_top = camera_get_view_y(cam)
    var cam_right = cam_left + camera_get_view_width(cam)
    var cam_bottom = cam_top + camera_get_view_height(cam)
    var max_radius = radius + waver_noise + waver_amplitude
    if x < cam_left - max_radius or
       x > cam_right + max_radius or
       y < cam_top - max_radius or
       y > cam_bottom + max_radius
        return
    
    // Waver effect
    var r = radius + waver_noise * random_range(-1, 1)
    var sub_amplitude = waver_amplitude
    var sub_frequency = waver_frequency / 1000
    for (var i = 0; i < subdivision; i++) {
        r += sub_amplitude * sin(sub_frequency * current_time + flicker_offsets[i])
        sub_frequency *= 3.3
    }
    r = max(0, r)
    
    // Tile bounds
    var left = floor((x-r)/tile_size)
    var right = floor((x+r)/tile_size)
    var top = floor((y-r)/tile_size)
    var bottom = floor((y+r)/tile_size)
    
    // Debug rectangle :P (is effected by light, currently)
    if debug_mode {
        draw_set_color(image_blend)
        draw_rectangle(left*tile_size, top*tile_size, right*tile_size + tile_size, bottom*tile_size + tile_size, true)
        draw_rectangle(left*tile_size+1, top*tile_size+1, right*tile_size + tile_size-1, bottom*tile_size + tile_size-1, true)
    }
    
    // Setup target surface
    if !surface_exists(target_surface) target_surface = surface_create(room_width, room_height)
    surface_set_target(target_surface)
    draw_clear_alpha(0, 0)
    
    // Scan for filled tiles
    vertex_begin(VBuffer, VertexFormat)
    for (var scan_x = left; scan_x <= right; scan_x++) {
        for (var scan_y = top; scan_y <= bottom; scan_y++) {
            var tile = tilemap_get(tilemap_id, scan_x, scan_y)
            if (tile != 0) {
                // Tile exists, get corners
                var px1 = scan_x * tile_size
                var py1 = scan_y * tile_size
                var px2 = px1 + tile_size
                var py2 = py1 + tile_size
                
                // Project a shadow
                if !SignTest(px1, py1, px2, py1, x, y) ProjectShadow(VBuffer, px1, py1, px2, py1, x, y, SHADOW_RANGE_MULT*max_radius)
                if !SignTest(px2, py1, px2, py2, x, y) ProjectShadow(VBuffer, px2, py1, px2, py2, x, y, SHADOW_RANGE_MULT*max_radius)
                if !SignTest(px2, py2, px1, py2, x, y) ProjectShadow(VBuffer, px2, py2, px1, py2, x, y, SHADOW_RANGE_MULT*max_radius)
                if !SignTest(px1, py2, px1, py1, x, y) ProjectShadow(VBuffer, px1, py2, px1, py1, x, y, SHADOW_RANGE_MULT*max_radius)
            }
        }
    }
    vertex_end(VBuffer)
    vertex_submit(VBuffer, pr_trianglelist, -1)
    surface_reset_target()
    
    // Put to global lighting surface, which will eventually get put to screen
    shader_set(LIGHT_SHADER)
    shader_set_uniform_f(LightPosRadius, x, y, r, 0)
    shader_set_uniform_f(ShadowColour, global.shadow_color.r, global.shadow_color.g, global.shadow_color.b, global.shadow_color.a)
    surface_set_target(global.lighting_surface)
    gpu_set_blendmode(bm_add)
    draw_surface_ext(target_surface, 0, 0, 1, 1, 0, image_blend, 1.0)
    gpu_set_blendmode(bm_normal)
    surface_reset_target()
    shader_reset()

}