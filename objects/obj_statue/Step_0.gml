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
                visible = false;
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
            instance_destroy();
        }
    }
}