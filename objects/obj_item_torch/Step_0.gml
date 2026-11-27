#macro MAX_DISTANCE_FROM_PLAYER 14
#macro H_SNAP 3
#macro FOLLOW_SPEED .3

if (!paused) {
    image_xscale = global.facing;
    depth = obj_player.depth + global.facing;

    //Failsafe for stuck torch
    if (point_distance(x, y, obj_player.x, obj_player.y) > MAX_DISTANCE_FROM_PLAYER) {
        x = obj_player.x + (H_SNAP * global.facing);
        y = obj_player.y +v_offset;
    }

    var _target_x = lerp(x, obj_player.x + (h_offset * global.facing), FOLLOW_SPEED);
    var _target_y = lerp(y, obj_player.y + v_offset, FOLLOW_SPEED);

    var _xsp = _target_x - x;
    var _ysp = _target_y - y;

    move_and_collide(_xsp, _ysp, _colliders);

    if (instance_exists(light)) {
        light.x = x;
        light.y = y - 7;
    }
    
    if part_system_exists(flame) {
        part_system_position(flame, x, y - 7);
        part_system_depth(flame, obj_player.depth + global.facing);
        
        // Scale flame with burnout
        part_system_colour(flame, c_white, light.radius / light.base_radius);
    }
}