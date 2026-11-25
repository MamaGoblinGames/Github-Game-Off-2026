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
        
        // play skitter away sound
        audio_play_sound_at(
            snd_skitter_away, // Your sound asset
            x, y, 0,            // World position (z = 0 for 2D)
            64,                 // falloff_ref: full volume within 64px
            320,                // falloff_max: completely silent at 320px
            1,                  // falloff_factor: standard 1.0 curve
            false,              // loop
            10,                 // priority
            1.25,                  // gain (optional: volume multiplier)
            random_range(0, 0.5),                  // offset (optional: start time)
            random_range(0.9, 1.1) // pitch (optional: subtle variation)
        );
        audio_stop_sound(idle_skitter_sound);

        instance_destroy();
    }
}