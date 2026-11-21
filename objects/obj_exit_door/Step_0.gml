var old_x = x;
var old_y = y;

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