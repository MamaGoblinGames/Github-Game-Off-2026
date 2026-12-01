if paused exit;

var _key_left  = keyboard_check(ord("A")) or keyboard_check(vk_left);
var _key_right = keyboard_check(ord("D")) or keyboard_check(vk_right);
var _key_up    = keyboard_check(ord("W")) or keyboard_check(vk_up);
var _key_down  = keyboard_check(ord("S")) or keyboard_check(vk_down);

var _xinput = _key_right - _key_left;
var _yinput = _key_down - _key_up;

var _vx = 0;
var _vy = 0;

var dist = sqrt(power(_xinput, 2) + power(_yinput, 2));
if dist != 0 and global.bug_anger < 80 && !global.pause_player_controls && global.controls_status.move {
    _vx = _xinput / dist * MOVE_SPEED;
    _vy = _yinput / dist * MOVE_SPEED;
    
    // Move and collide against the tilemap
    move_and_collide(_vx, _vy, _colliders);
}


// Sprites
var is_idle = false;
if (_vx > 0) {
    sprite_index = spr_player_walk_right;
    global.facing = 1;
}
else if (_vx < 0) {
    sprite_index = spr_player_walk_left; 
    global.facing = -1;
}
else if (abs(_vy) > 0) {
    if (global.facing == 1) {
        sprite_index = spr_player_walk_right;
    }
    else if (global.facing == -1) {
        sprite_index = spr_player_walk_left;
    }
}
else if (global.facing == 1) {
    sprite_index = spr_player_idle_right;
    is_idle = true;
}
else if (global.facing == -1) {
    sprite_index = spr_player_idle_left;
    is_idle = true;
}

if (!is_idle && !audio_is_playing(footstep_snd)) {
    // Pick a random index, avoiding the exact same sound twice in a row
    var _idx = irandom(array_length(footstep_sounds) - 1);
    if (_idx == last_footstep) {
        _idx = (_idx + 1) % array_length(footstep_sounds);
    }
    last_footstep = _idx;
    footstep_snd = audio_play_sound(footstep_sounds[_idx], 5, false, 1.3 *global.volume, 0.1, random_range(0.95, 1.05));
}

/* --- item interactions --- */

var _interact_range = 24;


// Find the single closest item to the player
var _nearest_item = noone;
var _shortest_dist = _interact_range;

// find the closest tablet that can be picked up
with (obj_interactable) {
    // Reset all interactable items
    is_highlighted = false;

    // Skip any item that can't be picked up
    if (!canInteract()) continue;

    var _dist = point_distance(x, y, other.x, other.y);
    if (_dist <= _shortest_dist) {
        _shortest_dist = _dist;
        _nearest_item = id;
    }
}

// highlight the nearest item and pick it up if e is pressed
if (_nearest_item != noone && !global.pause_player_controls) {
    _nearest_item.is_highlighted = true;
    
    if (keyboard_check_pressed(ord("E")) && global.controls_status.interact) {
        //_nearest_item.is_highlighted = false;
        switch (_nearest_item.object_index) {
            default:
                _nearest_item.interact();
                break;
        }
    }
    else if (keyboard_check_pressed(ord("R")) && global.controls_status.inspect) {
        switch (_nearest_item.object_index) {
            default:
                _nearest_item.inspect();
                break;
        }
    }
}

// Update ambient light position before draw step starts
if instance_exists(ambient_light) {
    ambient_light.x = x
    ambient_light.y = y
}

// Move camera
var cam = view_get_camera(0)
camera_set_view_pos(cam,
    lerp(camera_get_view_x(cam) + camera_get_view_width(cam)/2, x, CAMERA_SPEED_FACTOR) - camera_get_view_width(cam)/2,
    lerp(camera_get_view_y(cam) + camera_get_view_height(cam)/2, y, CAMERA_SPEED_FACTOR) - camera_get_view_height(cam)/2)

// move wall outliner
with (obj_wall_outliner) {
    x = other.x;
    y = other.y;
}
with (obj_wall_outliner_lines) {
    x = other.x;
    y = other.y;
}

// Update evil bugs of doom
var bug_level = get_point_light_level(x, y) - 0.1
if bug_level > 0.2 {
    if (global.bug_anger > 20){
        if not audio_is_playing(snd_skitter_away)
            audio_play_sound(snd_skitter_away, 10, false, 1.25*global.volume, random_range(0, 0.5), random_range(0.9, 1.1));
    } 
    global.bug_anger -= 2
}
if global.level > 0 global.bug_anger = clamp(global.bug_anger - bug_level/2, 0, 100)
if not audio_is_playing(snd_skitter_player) {
    audio_play_sound(snd_skitter_player, 5, false, global.bug_anger * global.volume / 100, random_range(0, 0.5), random_range(0.9, 1.1))
}
if not audio_is_playing(snd_skitter_player_layer2) {
    audio_play_sound(snd_skitter_player_layer2, 5, false, (global.bug_anger - 50) * global.volume / 100, random_range(0.3, 0.8), random_range(0.9, 1.1))
}
if global.bug_anger >= 99 {
    room_restart()
}
else if global.bug_anger > 20 {
    if bug_timer > 1000/global.bug_anger {
        bug_timer = 0
        var bug_dir = random(2*pi)
        var _x = cos(bug_dir) * 10
        var _y = sin(bug_dir) * 10
        part_type_direction(global.pt_bug, 0, 360, 0, 14);
        if global.bug_anger < 70 {
            part_type_speed(global.pt_bug, 1.5, 3.0, -0.02, 0.15);
            part_system_depth(global.ps_bugs, layer_get_depth("Tiles_Ground") - 1)
            part_particles_create(global.ps_bugs, x + _x, y + _y, global.pt_bug, 1)
        }
        else if global.bug_anger < 85 {
            part_type_speed(global.pt_bug, 0.5, 2.0, -0.02, 0.15);
            part_system_depth(global.ps_bugs, layer_get_depth("Instances_Lit") - 1)
            part_particles_create(global.ps_bugs, x + _x, y + _y, global.pt_bug, 1)
            bug_timer = 20
        }
        else {
            part_type_speed(global.pt_bug, 0.5, 1.0, -0.02, 0.15);
            part_system_depth(global.ps_bugs, layer_get_depth("Instances_Lit") - 1)
            part_particles_create(global.ps_bugs, x + _x, y + _y, global.pt_bug, 3)
            bug_timer = 1000
        }
    }
    else {
        bug_timer++
    }
    v_params.g_VignetteEdges = [1.4 - global.bug_anger/40, max(1.4 - global.bug_anger/100, 0.1)]
    fx_set_parameters(vignette, v_params)
    layer_set_fx(vignette_layer, vignette)
}
else {
    part_system_depth(global.ps_bugs, layer_get_depth("Tiles_Ground") - 1)
    part_type_speed(global.pt_bug, 1.5, 3.0, -0.02, 0.15);
    audio_stop_sound(snd_skitter_player)
    audio_stop_sound(snd_skitter_player_layer2)
}