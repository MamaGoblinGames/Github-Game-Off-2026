if (flicker_active) {
    var _dt = min(delta_time / 1000000, 0.1);

    flicker_elapsed += _dt;
    flicker_timer -= _dt;

    if (flicker_timer <= 0) {
        flicker_show_bad = !flicker_show_bad;

        visible = !flicker_show_bad;
        if (instance_exists(enemy)) {
            enemy.visible = flicker_show_bad;
        }

        flicker_interval = max(flicker_min_int, flicker_interval * flicker_accel);
        flicker_timer = flicker_interval;
    }

    if (flicker_elapsed >= flicker_total_time) {
        if (instance_exists(enemy)) {
            enemy.visible = true;
            visible = false;
        }
        global.pause_player_controls = false;
        instance_destroy();
    }
}

if (dark_phase != 0) {
    var _dt = min(delta_time / 1000000, 0.1);
    dark_elapsed += _dt;
    
    var bug_dir = random(2*pi)
    var _x = cos(bug_dir) * 10
    var _y = sin(bug_dir) * 10
    part_type_direction(global.pt_bug, 0, 360, 0, 14);
    part_type_speed(global.pt_bug, 1.5, 3.0, -0.02, 0.15);
    part_system_depth(global.ps_bugs, layer_get_depth("Tiles_Ground") - 1)
    part_particles_create(global.ps_bugs, x + _x, y + _y, global.pt_bug, dark_phase == 1 ? 3 : 1)

    if (dark_phase == 1) {
        // Expanding (ease-out: bursts out, creeps to full size)
        var _t = clamp(dark_elapsed / dark_grow_duration, 0, 1);
        dark_radius = dark_target * (1 - power(1 - _t, 2));

        if (_t >= 1) {
            dark_phase = 2;
            dark_elapsed = 0.0;
            // switch to enemy when in full darkness
            if (instance_exists(enemy)) {
                enemy.visible = true;
            }
            audio_play_sound(snd_skitter_away, 5, false, 0.75*global.volume, random_range(0, 0.5), random_range(0.9, 1.1))
            if skitter_snd != -1 && audio_is_playing(skitter_snd) {
                audio_stop_sound(skitter_snd)
            }
        }
    } else if (dark_phase == 2) {
        // Shrinking (ease-in: accelerates quickly back to 0)
        var _t = clamp(dark_elapsed / dark_shrink_duration, 0, 1);
        dark_radius = dark_target * (1 - power(_t, 2));

        if (_t >= 1) {
            dark_radius = 0.0;
            dark_phase = 0;
            depth = original_depth;
            global.pause_player_controls = false;
            if audio_is_playing(snd_skitter_away) {
                audio_stop_sound(snd_skitter_away)
            }
            instance_destroy();
        }
    }
}