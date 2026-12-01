event_inherited();

if _status == "picked up" {
    var this_follow_speed = follow_speed/(inventoryPos+1);
    var this_x_offset = (inventoryPos) * 6 * -global.facing - 5 * global.facing;
    x = lerp(x, obj_player.x + this_x_offset, this_follow_speed);
    y = lerp(y, obj_player.y + 1, this_follow_speed);
    
    depth = obj_player.depth + 5 + inventoryPos;
}