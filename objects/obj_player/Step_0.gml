if not paused {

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
move_and_collide(_vx, _vy, my_tilemap);

// Sprites

if (_vx > 0) {
    sprite_index = spr_player_walk_right;
    global.facing = 1;
}
else if (_vx < 0) {
    sprite_index = spr_player_walk_left; 
    global.facing = -1;
} 
    
}