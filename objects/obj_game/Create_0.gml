//sound shabang
//reverb = audio_effect_create(AudioEffectType.Reverb1);
//reverb.size = .5;
//reverb.damp = .4;
//reverb.mix = .5;
//
//delay = audio_effect_create(AudioEffectType.Delay);
//delay.time = .1;
//delay.feedback = .3;
//delay.mix = .25;
//
//lpf = audio_effect_create(AudioEffectType.LPF2);
//lpf.cutoff = 2000;
//
//
//audio_bus_main.effects[0] = reverb;
//audio_bus_main.effects[1] = delay;
//audio_bus_main.effects[2] = lpf;

global.controls_status = {
    cipher: false,
    move: false,
    torch: false,
    inspect: false,
    interact: false,
    put_down: false,
    pick_up: false,
    map: false,
    setAll: function(enable = true) {
        global.controls_status.cipher = enable;
        global.controls_status.move = enable;
        global.controls_status.torch = enable;
        global.controls_status.inspect = enable;
        global.controls_status.interact = enable;
        global.controls_status.put_down = enable;
        global.controls_status.pick_up = enable;
        global.controls_status.map = true;
    }
};

global.player_initial_pos = {
    x: obj_player.x,
    y: obj_player.y,
    set: false,
};

global.volume = 10;
global.torch_delete_chance = -1

tile_size = 16;
room_chunk_size = 16;
global.room_chunk_size_pixels = tile_size*room_chunk_size;

level = 0;
global.level = level;
function increaseLevel() {
    level++;
    global.level = level;
}

var _title_layer = layer_get_id("TitleScreen");
title_screen = {
    title_layer: _title_layer,
    title_text: layer_text_get_id(_title_layer, "GameTitleText"),
    title_alpha: 1,
    fading_title_out: false,
};

global.tutorial_info = {
    player: obj_player,
    wall_torch: obj_torch,
    player_torch: obj_item_torch,
    exit_door: obj_exit_door,
    initial_pos: global.player_initial_pos,
    title_screen: title_screen,
    waiting_for_shift: false,
    shift_pressed: false,
    esc_pressed: false,
    waiting_for_esc: false,
    waiting_for_space: false,
    space_pressed: false,
    waiting_for_m: false,
    m_pressed: 0,
    last_tablet_count: 0,
    hide_hover_text: true,
};

tutorial_steps = [
    {
        message: "While lost in a sand storm, you stumble across an ancient\nstructure, revealed by the shifting sands in the storm.\nYou take shelter in what looks like just the tip\nof something much larger, buried and lost to time.\n\nUse [w a s d] to walk around.",
        complete: function() {
            global.controls_status.inspect = true;
            global.controls_status.pick_up = true;
            global.controls_status.interact = true;
        },
        checkCompleted: function(tutorial_info) {
            var player = tutorial_info.player;
            var initial_pos = tutorial_info.initial_pos;
            var title_screen = tutorial_info.title_screen;
            // check if they've walked at least 2 tiles in each directiond
            if (!instance_exists(player) || !initial_pos.set) return false;
            if (!title_screen.fading_title_out) {
                var walked_far_enough = point_distance(player.x, player.y, initial_pos.x, initial_pos.y) > 16;
                if (walked_far_enough) {
                    title_screen.fading_title_out = true;
                }
            }
            else if (title_screen.title_alpha > 0) {
                // fade out
                title_screen.title_alpha = max(0, title_screen.title_alpha - 0.025);
                layer_text_alpha(title_screen.title_text, title_screen.title_alpha);
            
                if (title_screen.title_alpha <= 0) {
                    layer_set_visible(title_screen.title_layer, false);
                    title_screen.fading_title_out = false;
                    return true;
                }
            }
            return false;
        },
    }, {
        message: "Walk to a tan glyph tablet.\nHit [r] to inspect or [e] to pick up.\nTry picking one up.",
        complete: function() {},
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count > 0) {
                //tutorial_info.last_tablet_count = tablet_count;
                return true;
            }
            return false;
        },
    },
    {
        message: "Pick up another glyph tablet using [e].\nYou can hold up to 3 items.",
        complete: function() {
            global.controls_status.put_down = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count > 1) {
                //tutorial_info.last_tablet_count = tablet_count;
                return true;
            }
            return false;
        },
    },
    {
        message: "Put down a tablet by hitting [q]. This drops the first one.",
        complete: function() {
            global.tutorial_info.waiting_for_shift = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count < 2) {
                //tutorial_info.last_tablet_count = tablet_count;
                return true;
            }
            return false;
        },
    },
    {
        message: "You can light your torch by touching it to a lit flame.\nGo light it on one of the braziers.\nYour torch burns out, so you'll need to relight it often.",
        complete: function() {
            global.controls_status.torch = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.player_torch.light.radius > 0;
        },
    },
    {
        message: "Try using [e] to light one of the wall torches.\nYou can also use [r] on a lit wall torch to put it out.\nWall torches burn out slowly on their own.",
        complete: function() {
            global.controls_status.torch = true;
            global.tutorial_info.waiting_for_space = true;
        },
        checkCompleted: function(tutorial_info) {
            var lit = false;
            with tutorial_info.wall_torch {
                if (light.radius > 0) {
                    lit = true;
                }
            }
            return lit;
        },
    },
    {
        message: "Parts of the maze can shift in the dark.\nThere might be times when you want this to happen.\nHide your torch by holding [space].",
        complete: function() {
            global.controls_status.setAll(true);
            global.tutorial_info.waiting_for_m = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.space_pressed;
        },
    },
    {
        message: "Hit [m] to zoom out, then hit [m] again to zoom back in.",
        complete: function() {
            global.controls_status.setAll(true);
            global.tutorial_info.waiting_for_space = true;
            global.controls_status.cipher = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.m_pressed >= 2;
        },
    },
    {
        message: "Press [shift] to view your shift cipher wheel.",
        complete: function() {
            global.tutorial_info.waiting_for_esc = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.shift_pressed;
        },
    },
    {
        message: "Press [a] and [d] to rotate your shift cipher wheel. [esc] to close.",
        complete: function() {
            global.controls_status.setAll(true);
            global.tutorial_info.hide_hover_text = false;
            layer_set_visible("ControlsUILayer", true);
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.esc_pressed;
        },
    },
    {
        message: "To enter the next level of the maze, you'll need to place the correct\nGlyphs on the pedestals. It's not as simple as matching the glyphs.\nYou'll need the cypher key to know how many times to turn your\ncipher wheel. Inspect the gray cipher key tablet to determine the number\nof turns or use an already solved glyph pair to determine it.\nUse [e] to place or remove a tablet from a pedestal.",
        complete: function() {
            global.controls_status.setAll(true);
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.exit_door.moved;
        },
    },
    {
        message: "You've solved your first shift cipher code. Use [e] to descend the stairs\ndeeper into the Shifting Pantheon and discover the Crypt of the Old Gods.\n\nBeware of what lurks in the dark.\nBeware of the shifting maze.\nEach floor's maze is larger than the last.",
        complete: function() {
            global.controls_status.setAll(true);
        },
        checkCompleted: function(tutorial_info) {
            return false;
        },
    },
];
current_tutorial_step_i = 0;
current_tutorial_step = tutorial_steps[current_tutorial_step_i];
tutorial_complete = false;
function next_tutorial_step() {
    current_tutorial_step_i++;
    if (current_tutorial_step_i >= array_length(tutorial_steps)) {
        tutorial_complete = true;
        layer_set_visible("ControlsUILayer", true);
        layer_set_visible("TutorialUILayer", false);
    } else {
        current_tutorial_step = tutorial_steps[current_tutorial_step_i];
        global.tutorials_text.set(current_tutorial_step.message);
    }
}

room_width = global.room_chunk_size_pixels;
room_height = global.room_chunk_size_pixels;

maze_width = floor(room_width/tile_size/room_chunk_size);
maze_height = floor((room_height/tile_size/room_chunk_size));

global.wall_tilemap = layer_tilemap_get_id("Tiles_Wall");

global.controls_text = {
    _standard_text: "[wasd] move  |  [q] drop item  |  [m] map  |  [shift] cipher wheel  |  [space] hide torch",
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

global.tutorials_text = {
    _standard_text: "",
    _get_text_id: function () { // function instead of storing the value directly in case it changes
        return layer_text_get_id("TutorialUILayer", "TutorialText");
    },
    set: function(str) {
        layer_text_text(_get_text_id(), str);
    },
    reset: function() {
        layer_text_text(_get_text_id(), _standard_text);
    },
};

layer_set_visible("ControlsUILayer", false);
layer_set_visible("TabletUILayer", true);
layer_set_visible("TitleScreen", true);
layer_set_visible("TutorialUILayer", true);

instance_create_layer(obj_player.x, obj_player.y, "Tiles_Wall_Edge", obj_wall_outliner_lines);

_target_music_gain = global.volume * .10;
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

function resetCamera() {
    zoomed_out = false;
    current_zoom = 1;
}
resetCamera();
target_zoom_multiplier = 5;

function pause_all() {
    paused = true
    with obj_pausable_parent pause()
    layer_set_visible("PauseUILayer", true)
}

function unpause_all() {
    paused = false
    with obj_pausable_parent unpause()
    layer_set_visible("PauseUILayer", false)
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