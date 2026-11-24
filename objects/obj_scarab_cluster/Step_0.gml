if (!triggered) {
    for (var i = 0; i < array_length(bugs); i++) {
        var _b = bugs[i];
        if (get_point_light_level(x + _b.ox, y + _b.oy) >= light_threshold) {
            triggered = true;
            break;
        }
    }
} else {
    // convert micro seconds to seconds
    scatter_delay -= delta_time / 1000000;

    if (scatter_delay <= 0) {
        var _light = instance_nearest(x, y, obj_point_light);
        if (instance_exists(_light)) {
            var _flee_dir = point_direction(_light.x, _light.y, x, y);
            part_type_direction(global.pt_bug, _flee_dir - 65, _flee_dir + 65, 0, 14);
        }

        for (var i = 0; i < array_length(bugs); i++) {
            var _b = bugs[i];
            part_particles_create(global.ps_bugs, x + _b.ox, y + _b.oy, global.pt_bug, 1);
        }

        instance_destroy();
    }
}