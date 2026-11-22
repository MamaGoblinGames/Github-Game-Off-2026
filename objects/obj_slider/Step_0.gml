old_x = x;
old_y = y;

waslit = lit;
lit = false;

with (obj_point_light){
    if (point_distance(x, y, other.x, other.y) < (radius + (other.bbox_bottom-other.y + other.bbox_right-other.x)) && radius > 0 && shown && stops_walls)
    {
        other.lit = true;
        if (!other.waslit && !other.settled){
            other.vx *= -1;
            other.vy *= -1;
        }
        break;
    }
}

if (lit)
{
    settled = false;
}

if (!lit && !settled)
{
    if (array_length(move_and_collide(vx, vy, [wall_tilemap, obj_slider, obj_player])) > 0){
        vx *= -1;
        vy *= -1;
        settled = true;
    }
        
}

//if (dx != 0 || dy != 0 && !_moving) { // starting to move
    //_moving = true;
    //if (_playing_sound == noone && _moving_sound != noone) {
        //// play the scraping sound
        //_playing_sound = audio_play_sound(_moving_sound, 100, true, 3, 0, 0.7);
    //}
//}
//else if (dx == 0 && dy == 0 && _moving) { // stopped moving
    //_moving = false;
    //if (_playing_sound != noone) {
        //audio_stop_sound(_playing_sound);
        //_playing_sound = noone;
    //}
//}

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
