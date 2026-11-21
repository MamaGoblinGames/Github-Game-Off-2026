if paused return

// Burnout effect
if do_burnout {
    if radius <= 0 return;
    radius -= burnout_rate / game_get_speed(gamespeed_fps)
    burnout_rate = burnout_rate + burnout_rate_rate
}

// Allow skipping lighting frames
if not global.light_redraw return

// Cull outside screen bounds
var cam = view_camera[0]
var cam_left = camera_get_view_x(cam)
var cam_top = camera_get_view_y(cam)
var cam_right = cam_left + camera_get_view_width(cam)
var cam_bottom = cam_top + camera_get_view_height(cam)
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
    r += sub_amplitude * sin(sub_frequency * current_time + waver_offsets[i])
    sub_frequency *= 3.3
}
r = max(0, r)
if r == 0 return;

// Flicker effect
var c = image_blend
if do_flicker {
   flicker_value = clamp(flicker_value + random_range(-flicker_down_step, flicker_up_step), 0, 1)
   c = merge_colour(flicker_color_1, flicker_color_2, flicker_value)
}

// Tile bounds
var left = floor((x-max_radius)/tile_size)
var right = floor((x+max_radius)/tile_size)
var top = floor((y-max_radius)/tile_size)
var bottom = floor((y+max_radius)/tile_size)

// Debug rectangle :P (is effected by light, currently)
if debug_mode {
    draw_set_color(image_blend)
    draw_rectangle(left*tile_size, top*tile_size, right*tile_size + tile_size, bottom*tile_size + tile_size, true)
    draw_rectangle(left*tile_size+1, top*tile_size+1, right*tile_size + tile_size-1, bottom*tile_size + tile_size-1, true)
}

// Clear surface if resolution changed
var surface_size = ceil(2*max_radius*global.shadow_res_scale)
if surface_exists(target_surface) and surface_get_width(target_surface) != surface_size
    surface_free(target_surface)


nearby_objects_changed = false;
//check if shadow casters moved
with (obj_slider) {
    if (moved) {
        if (point_distance(x, y, other.x, other.y) < other.max_radius + (bbox_right + bbox_bottom)/2)
        {
            other.nearby_objects_changed = true;
            break;
        }
    }
}

// Keep track of whether the surface actually needs to be updated
var dirty =
shadow_dirty ||
x != last_x ||
y != last_y ||
nearby_objects_changed ||
(global.walls_changed && cast_shadows);


if !surface_exists(target_surface) {
    target_surface = surface_create(surface_size, surface_size)
    dirty = true
}

if dirty {
    shadow_dirty = false
    last_x = x
    last_y = y
    
    surface_set_target(target_surface)
    draw_clear_alpha(0, 0)
    
    // Lighter-weight shadowless lights
    if cast_shadows {
        
        // Scan for filled tiles
        var reach = SHADOW_RANGE_MULT*max_radius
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
                    
                    // Skip shared edges, don't know if this will work or not
                    var n_up = tilemap_get(tilemap_id, scan_x, scan_y-1) != 0
                    var n_right = tilemap_get(tilemap_id, scan_x+1, scan_y) != 0
                    var n_down = tilemap_get(tilemap_id, scan_x, scan_y+1) != 0
                    var n_left = tilemap_get(tilemap_id, scan_x-1, scan_y) != 0
                    
                    // Project a shadow
                    if !n_up and !SignTest(px1, py1, px2, py1, x, y) ProjectShadow(VBuffer, px1, py1, px2, py1, x, y, reach)
                    if !n_right and !SignTest(px2, py1, px2, py2, x, y) ProjectShadow(VBuffer, px2, py1, px2, py2, x, y, reach)
                    if !n_down and !SignTest(px2, py2, px1, py2, x, y) ProjectShadow(VBuffer, px2, py2, px1, py2, x, y, reach)
                    if !n_left and !SignTest(px1, py2, px1, py1, x, y) ProjectShadow(VBuffer, px1, py2, px1, py1, x, y, reach)
                }
            }
        }
        
        //cast object shadows
        
        with (obj_slider)
        {
            if (point_distance(x, y, other.x, other.y) < other.max_radius)
            {
                var px1 = bbox_left;
                 var py1 = bbox_top;
                 var px2 = bbox_right;
                 var py2 = bbox_bottom;
               
                 if (!SignTest(px1, py1, px2, py1, other.x, other.y)){
                    ProjectShadow(other.VBuffer, px1, py1, px2, py1, other.x, other.y, reach);
                    lit = true;
                }
                     
                 if (!SignTest(px2, py1, px2, py2, other.x, other.y)) {
                    ProjectShadow(other.VBuffer, px2, py1, px2, py2, other.x, other.y, reach);
                    lit = true;
                }
                     
                 if (!SignTest(px2, py2, px1, py2, other.x, other.y)){
                    ProjectShadow(other.VBuffer, px2, py2, px1, py2, other.x, other.y, reach);
                    lit = true;
                }
                     
                 if (!SignTest(px1, py2, px1, py1, other.x, other.y)){
                    ProjectShadow(other.VBuffer, px1, py2, px1, py1, other.x, other.y, reach);
                    lit = true;
                }
            }
        }
        
        vertex_end(VBuffer)
    }
    
    // Submit at lower res if necessary
    if vertex_get_number(VBuffer) > 0 {
        matrix_set(matrix_world, matrix_build(-(x-max_radius)*global.shadow_res_scale, -(y-max_radius)*global.shadow_res_scale, 0, 0, 0, 0, global.shadow_res_scale, global.shadow_res_scale, 1))
        vertex_submit(VBuffer, pr_trianglelist, -1)
        matrix_set(matrix_world, matrix_build_identity())
    }
    surface_reset_target()
}

// Add all the layers needed to make this look good
shader_set(LIGHT_SHADER) // Shader in question
shader_set_uniform_f(LightPosRadius, // Scaled and shifted position to place the light source
    (x-cam_left)*global.shadow_res_scale,
    (y-cam_top)*global.shadow_res_scale,
    r*global.shadow_res_scale, 0)
shader_set_uniform_f(ShadowColour, // The base color; needed to correctly add shadow color later
    global.shadow_color.r,
    global.shadow_color.g,
    global.shadow_color.b,
    global.shadow_color.a)
surface_set_target(global.lighting_surface) // The surface to put to
gpu_set_blendmode(bm_add) // Combine lights additively

// Put to global lighting surface, which will eventually get put to screen
draw_surface_ext(target_surface, (x-cam_left-max_radius)*global.shadow_res_scale, (y-cam_top-max_radius)*global.shadow_res_scale, 1, 1, 0, c, 1.0)

// Reset
gpu_set_blendmode(bm_normal)
surface_reset_target()
shader_reset()