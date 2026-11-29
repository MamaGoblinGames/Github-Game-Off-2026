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
if dist != 0 {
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
if (_nearest_item != noone) {
    _nearest_item.is_highlighted = true;
    if (keyboard_check_pressed(ord("E"))) {
        //_nearest_item.is_highlighted = false;
        switch (_nearest_item.object_index) {
            default:
                _nearest_item.interact();
                break;
        }
    }
    else if (keyboard_check_pressed(ord("R"))) {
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