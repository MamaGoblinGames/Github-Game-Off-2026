//sound shabang
reverb = audio_effect_create(AudioEffectType.Reverb1);
reverb.size = .5;
reverb.damp = .4;
reverb.mix = .2;

delay = audio_effect_create(AudioEffectType.Delay);
delay.time = .1;
delay.feedback = .3;
delay.mix = .1;

lpf = audio_effect_create(AudioEffectType.LPF2);
lpf.cutoff = 2000;


audio_bus_main.effects[0] = reverb;
audio_bus_main.effects[1] = delay;
audio_bus_main.effects[2] = lpf;

global.controls_status = {
    cipher: false,
    move: false,
    torch: false,
    inspect: false,
    interact: false,
    put_down: false,
    pick_up: false,
    place: false,
    map: false,
    hints: false,
    setAll: function(enable = true) {
        global.controls_status.cipher = enable;
        global.controls_status.move = enable;
        global.controls_status.torch = enable;
        global.controls_status.inspect = enable;
        global.controls_status.interact = enable;
        global.controls_status.put_down = enable;
        global.controls_status.pick_up = enable;
        global.controls_status.place = enable;
        global.controls_status.map = enable;
        global.controls_status.hints = enable;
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
    title_image: layer_sprite_get_id(_title_layer, "title_graphic"),
    title_image_crisp: layer_sprite_get_id(_title_layer, "title_grahic_crisp"),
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
        message: "While lost in a sand storm, you stumble across an ancient\nstructure, revealed by the shifting sands in the storm.\nYou take shelter in what looks like just the tip\nof something much larger, buried and lost to time.\n\nUse [W A S D] to walk around.",
        complete: function() {
            global.controls_status.hints = true;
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
                layer_sprite_alpha(title_screen.title_image, title_screen.title_alpha);
                layer_sprite_alpha(title_screen.title_image_crisp, title_screen.title_alpha);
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
        message: "Walk over to the glyph tablets laying on the floor to the right.\nHit [R] to view (then [ESC] to close) or [E] to pick up.\n\nTry picking one as many tablets as you can.",
        setup: function() {
            global.controls_status.inspect = true;
            global.controls_status.pick_up = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count == tutorial_info.player._inventory.maxTablets) {
                return true;
            }
            return false;
        },
    },
    {
        message: "You can only hold 3 items at a time.\nPressing [Q] will drop the first item you're holding.\n\n Drop all 3 tablets before we move on.",
        setup: function() {
            global.controls_status.put_down = true;
            global.controls_status.pick_up = false;
        },
        complete: function() {
            global.controls_status.pick_up = true;
            global.controls_status.interact = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count == 0) {
                return true;
            }
            return false;
        },
    },
    {
        message: "You can light your torch by touching it to a lit flame.\nYour torch burns out, so you'll need to relight it often.\n\nGo light it on one of the braziers.",
        
        complete: function() {
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.player_torch.light.radius > 0;
        },
    },
    {
        message: "Try using [E] to light one of the wall torches.\nYou can also use [R] on a lit wall torch to put it out.\nWall torches burn out slowly on their own.",
        setup: function() {
            global.controls_status.torch = true;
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
        message: "Parts of the maze can shift in the dark.\nThere might be times when you want this to happen.\nHide your torch by holding [SPACE].",
        setup: function() {
            global.tutorial_info.waiting_for_space = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.space_pressed;
        },
    },
    {
        message: "Hit [M] to switch to the map view.\nThe map will let you see lit areas,\nincluding any torches you've lit along the path.\n\nHit [M] again to zoom back in",
        setup: function() {
            global.controls_status.map = true;
            global.tutorial_info.waiting_for_m = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.m_pressed >= 2;
        },
    },
    {
        message: "Press [SHIFT] to view your shift cipher wheel.\nPress [A] and [D] to rotate your shift cipher wheel.",
        setup: function() {
            global.controls_status.cipher = true; 
            global.tutorial_info.waiting_for_shift = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.shift_pressed;
        },
    },
    {
        message: "You'll learn more about using your wheel later. Press [ESC] to close.",
        setup: function() {
            global.tutorial_info.waiting_for_esc = true;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.esc_pressed;
        },
    },
    {
        message: "To enter the next level of the maze, you'll need to place the correct\nglyphs on the pedestals. It's not as simple as matching the glyphs.\nYou'll need the cypher key to know how many times to turn your\ncipher wheel. Inspect the gray cipher key tablet to determine the number\nof turns or use an already solved glyph pair to determine it.\nUse [E] to place or remove a tablet from a pedestal.",
        setup: function() {
            global.controls_status.setAll(true);
            global.tutorial_info.hide_hover_text = false;
            layer_set_visible("ControlsUILayer", true);
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.exit_door.moved;
        },
    },
    {
        message: "You've solved your first shift cipher code. Use [E] to descend the stairs\ndeeper into the Shifting Pantheon and discover the Crypt of the Old Gods.\n\nBeware of what lurks in the dark.\nBeware of the shifting maze.\nEach floor's maze is larger than the last.",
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
        if (struct_exists(current_tutorial_step, "setup")) {
            current_tutorial_step.setup();
        }
    }
}

room_width = global.room_chunk_size_pixels;
room_height = global.room_chunk_size_pixels;

maze_width = floor(room_width/tile_size/room_chunk_size);
maze_height = floor((room_height/tile_size/room_chunk_size));

global.wall_tilemap = layer_tilemap_get_id("Tiles_Wall");

global.controls_text = {
    _standard_text: "[WASD] move  |  [Q] drop item  |  [M] map  |  [SHIFT] cipher wheel  |  [SPACE] hide torch  |  [H] hints",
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
layer_set_visible("HintsUILayer", false);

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

hints_ui = {
    _layer: "HintsUILayer",
    _label: "hint_label",
    _title: "hint_title",
    _body: "hint_body",
    is_revealed: false,
    is_shown: false,
    _i: 0,
    _body_text: "",
    _hints: [
        {
            title: "How is each floor created? Is it the same each time?",
            body: "Each floor of the maze has a central chamber, where the stairs and ever-burning braziers are, and 8 sanctuaries spread at the edges of the maze (top, top right, right, bottom right, bottom, bottom left, left, top left). All of the winding paths and that make up the rest of the maze are 100% dynamically generated each time you start a level, so no two plays are the same. Each time you descend to the next floor, the maze grows and those sanctuaries remain at the edges as described - farther from the central chamber.",
        },
        {
            title: "I can't pick up any more tablets, what's up with that?",
            body: "You adventurer can only carry 3 items at a time. If you're already holding 3 items, hit [Q] to drop the first item in the list or use [E] when near a pedestal to place an item on it. Managing what you're carrying is an important skill within the maze.",
        },
        {
            title: "When and how do the walls in the maze shift?",
            body: "You can spot shifting walls because they are all black. If one of this is lit up, then goes into darkness, the wall will move until it hits light, another wall, or you. Lighting a wall with your torch, then using [SPACE] to hide your torch can be an effective way to intentionally manipulate shifting walls. Try going up to a all-black wall with your torch, then hiding it to make the wall move. You can even pin one in place using a wall torch.",
        },
        {
            title: "What happens if I'm in the dark too long?",
            body: "If you find yourself intentionally or unintentionally in the dark for too long, scarabs that hide in the shadows will start to swarm you. You can scare them off with any light. Get to a lit area or use your torch to scare them off. If you don't before long you'll completely consumed by the swarm and you'll restart at the begging of the current floor. Other things may pursue you in the dark too, so manage your light wisely.",
        },
        {
            title: "Where do I find the glyph tablets?",
            body: "After the intro level, the glyph tablets are spread throughout the maze. Each glyph is associated with one of the old gods and can be found in the sanctuary for that god. You might notice that there are glyphs etched on the floor of the central chamber. Those glyphs show you the direction of that sanctuary within the maze. For example, the spiral tablet is in the sanctuary that is at the bottom, center room of the maze. That tells you where the sanctuary room and its tablet is, but since it is a maze, that doesn't necessarily mean the way to that room is through the bottom door of the central chamber. That way could be a dead end, so you might need to go out the left door and work your way down.",
        },
        {
            title: "How do I read the cipher key tablets (the gray tablets)?",
            body: @" To view one, hit [R] while it is highlighted.  You can also view the first item you are carrying by hitting [R] when you have nothing else highlighted.
The civilization that made this structure used a numbering system that used connected lines to indicate a quantities up to three. So:
1: |
2: |¯
3: |¯| 
4: |¯| |
5: |¯| |¯
6: |¯| |¯|
and so on. This will tell you how many time to turn the cipher wheel to the right, from its starting position (where all the glyphs are matched up).",
        },
        {
            title: "How do I read the cipher wheel to solve the glyph puzzle?",
            body: @"There are two ways you can use your cipher wheel to decode the glyphs you need to place on the pedestals. Once you find the right position for the rings, keeping it in that position lets you decode any glyph shown on the pedestals.
1. The cipher key (from the gray tablets). If you have a key that says 3, for example. That means you should open your cipher wheel, make sure it's in the starting position - all glyphs are matched up, with the sprout glyph (Y-shaped symbol) at the top. Then turn it 3 times clockwise using [D]. On the outer ring, find the glyph that's in front of the pedestal you're trying to solve. The glyph on the inner ring that is aligned with that glyph is the answer. As an example, if you have a cipher key of 5 and the pedestal is requesting the eye glyph, you know the answer is the star glyph.
2. An already solved pedestal. If you don't already know the cipher key, but you have one pedestal solved already, that too will tell you how to turn your wheel. Using the example from above, if the eye pedestal was solved (has the star glyph on it and it's glowing) then you know you should line up the outer eye with the inner star. Now any other glyph you need to solve for, just find that glyph on the outer ring and look at the glyph on the inner ring.",
        },
    ],
    _set_hint: function() {
        is_revealed = false;
        var new_hint = _hints[_i];
        layer_text_text(layer_text_get_id(_layer, _label), $"HINT #{_i+1}");
        layer_text_text(layer_text_get_id(_layer, _title), new_hint.title);
        layer_text_text(layer_text_get_id(_layer, _body), "hit [SPACE] to reveal");
        _body_text = new_hint.body;
    },
    show: function() {
        _set_hint(_i);
        layer_set_visible(_layer, true);
        is_shown = true;
    },
    hide: function() {
        layer_set_visible(_layer, false);
        is_revealed = false;
        is_shown = false;
    },
    reveal_hint: function() {
        layer_text_text(layer_text_get_id(_layer, _body), _body_text);
        is_revealed = true;
    },
    previous: function() {
        if (_i == 0) {
            _i = array_length(_hints) - 1;
        } else {
            _i = (_i - 1) % array_length(_hints);
        }
        _set_hint();
    },
    next: function() {
        _i = (_i + 1) % array_length(_hints);
        show_debug_message($"_i={_i}");
        _set_hint();
    }
};

/* debugging */
if debug_mode {
    avg_fps = 0
    avg_fps_real = 0
    avg_fps_display = 0
    avg_fps_real_display = 0
    fps_frame = 0
    fps_display_interval = 60
}