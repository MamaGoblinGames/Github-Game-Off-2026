if (flicker_active) {
    var _dt = min(delta_time / 1000000, 0.1);

    flicker_elapsed += _dt;
    flicker_timer   -= _dt;

    if (flicker_timer <= 0) {
        flicker_show_bad = !flicker_show_bad;

        visible = !flicker_show_bad;
        if (instance_exists(bad_inst)) {
            bad_inst.visible = flicker_show_bad;
        }

        flicker_interval = max(flicker_min_int, flicker_interval * flicker_accel);
        flicker_timer = flicker_interval;
    }

    if (flicker_elapsed >= flicker_total_time) {
        if (instance_exists(bad_inst)) {
            bad_inst.visible = true;
        }
        instance_destroy();
        global.pause_player_controls = false;
    }
}