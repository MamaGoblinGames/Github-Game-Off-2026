old_x = x;
old_y = y;

waslit = lit;
lit = false;

/*
if (get_point_light_level(bbox_right, bbox_bottom, wall_tilemap) > 0 ||
    get_point_light_level(bbox_right, bbox_top, wall_tilemap) > 0 ||
    get_point_light_level(bbox_left, bbox_bottom, wall_tilemap) > 0 ||
    get_point_light_level(bbox_left, bbox_top, wall_tilemap) > 0 ||
    get_point_light_level(x, y, wall_tilemap) > 0)
{
     * */
if is_lit(bbox_right, bbox_bottom) or
   is_lit(bbox_right, bbox_top) or
   is_lit(bbox_left, bbox_bottom) or
   is_lit(bbox_left, bbox_top) or 
   is_lit(x, y) {
    lit = true;
    if (!waslit && !settled){
        vx *= -1;
        vy *= -1;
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
