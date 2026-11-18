if not paused {
    image_xscale = global.facing;
    depth = obj_player.depth + global.facing;
    x = lerp(x, obj_player.x + (10*global.facing), follow_speed);
    y = lerp(y, obj_player.y + 1, follow_speed);
    if instance_exists(light) {
        light.x = x
        light.y = y - 7
    }
    
    part_system_position(flame, x, y - 7);
    part_system_depth(flame, global.facing * 1000);
    
    //scale flame with burnout
    part_system_colour(flame,c_white,light.radius/light.base_radius)
}