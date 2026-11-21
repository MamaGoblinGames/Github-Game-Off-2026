old_x = x;
old_y = y;

if (x != goal_x)
{
    x += clamp(goal_x - x, -move_speed, move_speed);
}

if (y != goal_y)
{
    y += clamp(goal_y - y, -move_speed, move_speed);
}

dx = x - old_x;
dy = y - old_y;

if (dx == 0 && dy == 0 && _playing_sound != noone) {
    audio_stop_sound(_playing_sound);
    _playing_sound = noone;
}

with (obj_player)
{
    if (place_meeting(x, y, other))
    {
        x += other.dx;
        y += other.dy;
    }
}
with (obj_item_torch)
{
    if (place_meeting(x, y, other))
    {
        x += other.dx;
        y += other.dy;
    }
}