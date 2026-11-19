if (!paused) {
    image_xscale = global.facing;
    depth = obj_player.depth + global.facing;

    //Failsafe for stuck torch
    if (point_distance(x, y, obj_player.x, obj_player.y) > 150) {
        x = obj_player.x;
        y = obj_player.y;
    }

    var _target_x = lerp(x, obj_player.x + (10 * global.facing), follow_speed);
    var _target_y = lerp(y, obj_player.y + 1, follow_speed);

    var _xsp = _target_x - x;
    var _ysp = _target_y - y;

    move_and_collide(_xsp, _ysp, wall_tilemap);

    if (instance_exists(light)) {
        light.x = x;
        light.y = y - 7;
    }
    
    part_system_position(flame, x, y - 7);
    part_system_depth(flame, obj_player.depth + global.facing);
    
    // Scale flame with burnout
    part_system_colour(flame, c_white, light.radius / light.base_radius);
}