if (scattered) {
    // Move the emitter away with the fleeing bugs
    x += lengthdir_x(flee_spd, flee_dir);
    y += lengthdir_y(flee_spd, flee_dir);
    audio_emitter_position(emitter, x, y, 0);

    // Clean up once the sound finishes
    if (!audio_is_playing(scatter_snd)) {
        if debug_mode show_debug_message($"destroying myself: idle_playing={audio_is_playing(idle_snd)}");
        instance_destroy();
    }
    exit;
}

if (!triggered) {
    for (var i = 0; i < array_length(bugs); i++) {
        var _b = bugs[i];
        if (get_point_light_level(x + _b.ox, y + _b.oy) >= light_threshold) {
            triggered = true;
            break;
        }
    }
} else {
    scatter_delay -= min(delta_time / 1000000, 0.1);

    if (scatter_delay <= 0) {
        var _light = instance_nearest(x, y, obj_point_light);
        if (instance_exists(_light)) {
            flee_dir = point_direction(_light.x, _light.y, x, y);
            part_type_direction(global.pt_bug, flee_dir - 65, flee_dir + 65, 0, 14);
        }

        for (var i = 0; i < array_length(bugs); i++) {
            var _b = bugs[i];
            part_particles_create(global.ps_bugs, x + _b.ox, y + _b.oy, global.pt_bug, 1);
        }

        // Swap idle loop for the scatter sound
        audio_stop_sound(idle_snd);
        scatter_snd = audio_play_sound_on(emitter, snd_skitter_away, false, 10, 1.25*global.volume, random_range(0, 0.5), random_range(0.9, 1.1));

        scattered = true;
        visible   = false; // Stop drawing the idle bugs
    }
}