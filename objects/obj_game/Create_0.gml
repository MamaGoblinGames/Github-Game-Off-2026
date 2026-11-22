
global.controls_text = {
    _standard_text: "[wasd] move  |  [e] pick up / place  |  [q] drop  |  [r] inspect  |  [m] map  |  [shift] cipher wheel",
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
//instance_create_layer(x, y, "ControlsUILayer", obj_tablet_zoomed);


// Start the sound at 0 volume (gain = 0)
var _music = audio_play_sound(snd_music_1, 1, true, .1);

// Fade in to full volume over 10 seconds
audio_sound_gain(_music, 1, 10000);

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

if debug_mode {
    avg_fps = 0
    avg_fps_real = 0
    avg_fps_display = 0
    avg_fps_real_display = 0
    fps_frame = 0
    fps_display_interval = 60
}