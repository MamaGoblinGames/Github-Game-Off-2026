// chance that a statue will transform when a tablet is picked up
_danger_chance = debug_mode ? 1 : 0.5;

// maximum enemies that will be created when a tablet is picked up
_max_enemies = debug_mode ? 10000 : global.level * 2;

_triggered = false;

depth += 40;

enemy = noone;
flicker_active = false;
flicker_timer = 0;
flicker_interval = 0.25; // Starting gap in seconds
flicker_min_int = 0.04; // Fastest swap speed (25 swaps/sec)
flicker_accel = 0.78; // Multiplier per swap
flicker_total_time = 2;  // Total transition length in seconds
flicker_elapsed = 0;
flicker_show_bad = false;

function trigger() {
    if _triggered return;
    _triggered = true;
    
    var enemy_count = instance_number(obj_enemy_statue);
    if enemy_count < _max_enemies && random(1.0) < _danger_chance {
        global.pause_player_controls = true;
        enemy = instance_create_depth(x, y, depth - 1, obj_enemy_statue, {image_xscale: image_xscale})
        enemy.image_index = image_index
        enemy.visible = false
        flicker_active = true
    }
}
