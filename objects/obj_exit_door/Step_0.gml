event_inherited();

if (is_moving) {
    move_elapsed += min(delta_time / 1000000, 0.1);
    var _t = clamp(move_elapsed / move_duration, 0, 1);

    // Smooth ease-out (remove this line for a constant linear slide)
    var _eased = 1 - power(1 - _t, 3);

    x = lerp(move_start_x, move_target_x, _eased);

    if (_t >= 1) {
        x = move_target_x; // Snap cleanly to the exact pixel
        is_moving = false;
        if (_playing_sound != noone) {
            audio_stop_sound(_playing_sound);
            _playing_sound = noone;
            layer_set_visible(layer_get_id("Camera_Shake"), false);
        }
    }
}

with (obj_player)
{
    if (place_meeting(x, y, other))
    {
        move_and_collide(other.vx,other.vy, wall_tilemap)
    }
}
with (obj_item_torch) 
{
    if (place_meeting(x, y, other))
    {
        move_and_collide(other.vx,other.vy, wall_tilemap)
    }
}
