global.volume = 3;

tile_size = 16;
room_chunk_size = 16;
global.room_chunk_size_pixels = tile_size*room_chunk_size;
//maze_width = 2;
maze_width = floor(room_width/tile_size/room_chunk_size);
//maze_height = 2;
maze_height = floor((room_height/tile_size/room_chunk_size));
global.maze_center_chunk = {
    xPos: floor(maze_width/2),
    yPos: floor(maze_height/2),
    xPixels: floor(maze_width/2) * global.room_chunk_size_pixels,
    yPixels: floor(maze_height/2) * global.room_chunk_size_pixels,
};

show_debug_message($"tile_size={tile_size}; room_chunk_size={room_chunk_size}; room_width={room_width}; room_height={room_height}; maze_width={maze_width}; maze_height={maze_height}");

/* Maze generation */
if (asset_has_tags(room, "dynamic-maze", asset_room)) {
    show_debug_message("[MAZE GEN] generating maze");
    var maze = ds_grid_create(maze_width, maze_height);
    ds_grid_clear(maze, 0);
    
    var maze_fixed_rooms = ds_grid_create(maze_width, maze_height);
    ds_grid_clear(maze_fixed_rooms, noone);
    
    maze[# global.maze_center_chunk.xPos, global.maze_center_chunk.yPos] = NORTH | SOUTH | EAST | WEST;
    maze_fixed_rooms[# global.maze_center_chunk.xPos, global.maze_center_chunk.yPos] = rm_centre;
    
    // shrine 0
    maze[# 0, 0] = EAST;
    maze_fixed_rooms[# 0, 0] = rm_shrine_0;
    // shrine 1
    maze[# 2, 0] = SOUTH;
    maze_fixed_rooms[# 2, 0] = rm_shrine_1;
    // shrine 2
    maze[# 4, 0] = SOUTH;
    maze_fixed_rooms[# 4, 0] = rm_shrine_2;
    // shrine 3
    maze[# 4, 2] = WEST;
    maze_fixed_rooms[# 4, 2] = rm_shrine_3;
    // shrine 4
    maze[# 0, 2] = EAST;
    maze_fixed_rooms[# 0, 2] = rm_shrine_4;
    // shrine 5
    maze[# 0, 4] = NORTH;
    maze_fixed_rooms[# 0, 4] = rm_shrine_5;
    // shrine 6
    maze[# 2, 4] = NORTH;
    maze_fixed_rooms[# 2, 4] = rm_shrine_6;
    // shrine 7
    maze[# 4, 4] = WEST;
    maze_fixed_rooms[# 4, 4] = rm_shrine_7;
    
    
    generate_with_graph(maze);
    
    for (var i = 0; i < array_length(global.flattened_chunk_options); i++) {
        RoomLoader.DataInit(global.flattened_chunk_options[i]);
    }
    
    put_maze_to_room_chunks(maze, maze_fixed_rooms); 
    ds_grid_destroy(maze);
    ds_grid_destroy(maze_fixed_rooms);
    obj_player.x = global.maze_center_chunk.xPixels + tile_size*4;
    obj_player.y = global.maze_center_chunk.yPixels + tile_size*4;
}

global.wall_tilemap = layer_tilemap_get_id("Tiles_Wall");

global.controls_text = {
    _standard_text: "[wasd] move  |  [e] pick / place  |  [q] drop  |  [r] inspect  |  [m] map  |  [c] cipher wheel  |  [shft] hide torch",
    _get_text_id: function () { // function instead of storing the value directly in case it changes
        return layer_text_get_id("ControlsUILayer", "ControlsHelpUI");
    },
    set: function(str) {
        layer_text_text(_get_text_id(), str);
    },
    reset: function() {
        layer_text_text(_get_text_id(), _standard_text);
    },
};
global.controls_text.reset();
layer_set_visible("ControlsUILayer", true);
layer_set_visible("TabletUILayer", true);

instance_create_layer(obj_player.x, obj_player.y, "Tiles_Wall_Edge", obj_wall_outliner_lines);

_target_music_gain = global.volume * .1;
_music_gain = 0; // start at 0, then fade in (in Step)
_music_fade_time_seconds = 10;
_music = audio_play_sound(snd_music_1, 1, true, _music_gain);

// Set up 2D positional sound
audio_falloff_set_model(audio_falloff_linear_distance_clamped);
// All defaults except for the -1 in the up_y param
// Setting up_y to -1 flips the listener right-side-up for 2D space so +X pans to the right ear and -X pans to the left ear.
audio_listener_orientation(0, 0, 1000, 0, -1, 0);

// use this if we want it random on every run
// comment out if we want a fixed seed
randomize();

// Create Event
cam = view_camera[0];
base_w = camera_get_view_width(cam);
base_h = camera_get_view_height(cam);

zoomed_out = false;
current_zoom = 1;
target_zoom_multiplier = 5;


function pause_all() {
    paused = true
    with obj_pausable_parent pause()
}

function unpause_all() {
    paused = false
    with obj_pausable_parent unpause()
}

function set_lighting_graphics_level(level) {
    if not struct_exists(global.lighting_graphics_levels, level) return;
    global.selected_lighting_graphics_level = level
    global.shadow_res_scale = global.lighting_graphics_levels[$level].shadow_res_scale
    global.light_update_interval = global.lighting_graphics_levels[$level].light_update_interval
}

#macro LIGHT_SHADER shd_light_smooth
#macro SHADOW_RANGE_MULT 7.6
#macro SLIDER_SHADOW_MULT 1.6

global.light_redraw = true
global.walls_changed = false
global.lighting_frame = 0
global.lighting_graphics_levels = {
    low: {
        shadow_res_scale: 0.25,
        light_update_interval: 3
    },
    medium: {
        shadow_res_scale: 0.5,
        light_update_interval: 2
    },
    high: {
        shadow_res_scale: 1.0,
        light_update_interval: 1
    },
    custom: {
        shadow_res_scale: 1.0,
        light_update_interval: 3
    }
}
global.selected_lighting_graphics_level = "high"
global.shadow_res_scale = global.lighting_graphics_levels.high.shadow_res_scale
global.light_update_interval = global.lighting_graphics_levels.high.light_update_interval
global.soft_shadows = false

var surface_width = ceil(camera_get_view_width(view_camera[0])*global.shadow_res_scale)
var surface_height = ceil(camera_get_view_height(view_camera[0])*global.shadow_res_scale)
global.lighting_surface = surface_create(surface_width, surface_height)

shadow_colors = [
    {r:0.5, g:0.0, b:0.1, a:1.0},   // Brighter red-maroon
    {r:0.3, g:0.0, b:0.1, a:1.0},   // Darker red-maroon
    {r:0.5, g:0.1, b:0.0, a:1.0},   // Brighter orange
    {r:0.3, g:0.1, b:0.0, a:1.0},   // Darker orange
    {r:0.15, g:0.05, b:0.0, a:1.0}, // Darkest orange
    {r:0.3, g:0.2, b:0.0, a:1.0},   // Sandy yellow-orange
    {r:0.0, g:0.2, b:0.1, a:1.0},   // Teal/watery
    {r:0.2, g:0.1, b:0.2, a:1.0},   // Neutral?
    {r:0.1, g:0.1, b:0.1, a:1.0},   // Neutral
    {r:0.2, g:0.0, b:0.2, a:1.0},   // I read somewhere that shadows should be purple
    {r:0.0, g:0.0, b:0.0, a:1.0},   // Pitch black
    {r:0.0, g:0.0, b:0.0, a:0.0},   // Oppressive dark
    {r:0.5, g:0.0, b:0.0, a:1.0},   // R
    {r:0.0, g:0.5, b:0.0, a:1.0},   // G
    {r:0.0, g:0.0, b:0.5, a:1.0},   // B
    {r:0.5, g:0.5, b:0.5, a:1.0},   // Decorative lights
    {r:1.0, g:1.0, b:1.0, a:1.0},   // Full bright
]
shadow_color_names = [
    "Brighter red-maroon",
    "Darker red-maroon",
    "Brighter orange",
    "Darker orange",
    "Darkest orange",
    "Sandy yellow-orange",
    "Teal/watery",
    "Neutral?",
    "Neutral",
    "I read somewhere that shadows should be purple",
    "Pitch black",
    "Oppressive dark",
    "R",
    "G",
    "B",
    "Decorative lights",
    "Full bright"
]
shadow_color_id = 10
global.shadow_color = shadow_colors[shadow_color_id]

ShadowColour = shader_get_uniform(shd_add_color, "u_fShadowColour")

global.shadow_casters = tag_get_asset_ids("shadow_caster", asset_object);
array_push(global.shadow_casters, global.wall_tilemap);

/* scarab particle system */
global.ps_bugs = part_system_create();
part_system_depth(global.ps_bugs, layer_get_depth("Tiles_Ground") - 1);
global.pt_bug = part_type_create();
part_type_sprite(global.pt_bug, spr_scarab, true, false, false);
part_type_size(global.pt_bug, 1, 1, 0, 0);
part_type_speed(global.pt_bug, 1.5, 3.0, -0.02, 0.15);
part_type_direction(global.pt_bug, 0, 359, 0, 14);
part_type_orientation(global.pt_bug, 0, 0, 0, 0, true);
part_type_alpha3(global.pt_bug, 1, 1, 0);
part_type_life(global.pt_bug, 35, 55);

/* Culling */
cull_padding = 2*global.room_chunk_size_pixels; // extra pixels around the camera view
cull_interval = 10; // run every X frames
cull_timer = 0;
cull_total_instances = instance_count;
cull_last_active = -1;
// objects that must stay active regardless of camera position
cull_always_active = [obj_player, obj_cipher_wheel, obj_tablet_zoomed];

/* debugging */
if debug_mode {
    avg_fps = 0
    avg_fps_real = 0
    avg_fps_display = 0
    avg_fps_real_display = 0
    fps_frame = 0
    fps_display_interval = 60
}