#macro MAX_DISTANCE_FROM_PLAYER 14
#macro H_SNAP 3
#macro H_OFFSET 10
#macro V_OFFSET 1
#macro FOLLOW_SPEED 0.25

if (!paused) {
    image_xscale = global.facing;
    depth = obj_player.depth + global.facing;

    //Failsafe for stuck torch
    if (point_distance(x, y, obj_player.x, obj_player.y) > MAX_DISTANCE_FROM_PLAYER) {
        x = obj_player.x + (H_SNAP * global.facing);
    }

    var _target_x = lerp(x, obj_player.x + (H_OFFSET * global.facing), FOLLOW_SPEED);
    var _target_y = lerp(y, obj_player.y + V_OFFSET, FOLLOW_SPEED);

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