if paused {
    return;
}

var _key_left  = keyboard_check(ord("A")) or keyboard_check(vk_left);
var _key_right = keyboard_check(ord("D")) or keyboard_check(vk_right);
var _key_up    = keyboard_check(ord("W")) or keyboard_check(vk_up);
var _key_down  = keyboard_check(ord("S")) or keyboard_check(vk_down);

var _xinput = _key_right - _key_left;
var _yinput = _key_down - _key_up;


var _vx = _xinput * move_speed;
var _vy = _yinput * move_speed;
//if (_vx != 0 && _vy != 0) {
    //_vx *= 1/sqrt(2);
    //_vy *= 1/sqrt(2);
//}

// Move and collide against the tilemap
move_and_collide(_vx, _vy, wall_tilemap);

// Sprites

if (_vx > 0) {
    sprite_index = spr_player_walk_right;
    global.facing = 1;
}
else if (_vx < 0) {
    sprite_index = spr_player_walk_left; 
    global.facing = -1;
}

/* --- item interactions --- */

var _interact_range = 24;

// Reset all interactable items
with (obj_tablet) {
    is_highlighted = false;
}

// Find the single closest item to the player
var _nearest_tablet = noone;
var _shortest_dist = _interact_range;

// find the closest tablet that can be picked up
with (obj_tablet) {
    is_highlighted = false;

    // Skip any item that can't be picked up
    if (!canPickup()) continue;

    var _dist = point_distance(x, y, other.x, other.y);
    if (_dist <= _shortest_dist) {
        _shortest_dist = _dist;
        _nearest_tablet = id;
    }
}

// highlight the nearest tablet and pick it up if e is pressed
if (_nearest_tablet != noone) {
    _nearest_tablet.is_highlighted = true;
    if (keyboard_check_pressed(ord("E"))) {
        _nearest_tablet.is_highlighted = false;
        with obj_tablet_zoomed {
            open(_nearest_tablet)
        }
    }
}

// Update ambient light position before draw step starts
if instance_exists(ambient_light) {
    ambient_light.x = x
    ambient_light.y = y
}
