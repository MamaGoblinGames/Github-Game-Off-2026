// chance that a statue will transform when a tablet is picked up
_danger_chance = debug_mode ? 1 : 0.5;

// maximum enemies that will be created when a tablet is picked up
_max_enemies = debug_mode ? 10000 : global.level * 2;

_triggered = false;

depth += 40;

original_depth = depth;

enemy = noone;
flicker_active = false;
flicker_timer = 0;
flicker_interval = 0.15; // Starting gap in seconds
flicker_min_int = 0.04; // Fastest swap speed (25 swaps/sec)
flicker_accel = 0.78; // Multiplier per swap
flicker_total_time = 0.4;  // Total transition length in seconds
flicker_elapsed = 0;
flicker_show_bad = false;

u_dark_radius = shader_get_uniform(shd_dark_radiate, "u_radius");
u_dark_softness = shader_get_uniform(shd_dark_radiate, "u_softness");
u_dark_time = shader_get_uniform(shd_dark_radiate, "u_time");

dark_active = false;
dark_phase = 0; // 0 = idle, 1 = expanding, 2 = shrinking
dark_radius = 0.0;
dark_target = 0.85;
dark_grow_duration = 1.8;  // Seconds to expand out
dark_shrink_duration = 1.0; // Seconds to snap back in
dark_elapsed = 0.0;
dark_alpha = 0.975; // Max opacity (1.0 = pitch black)
dark_color = c_black;

skitter_snd = -1;

function trigger(lights) {
    if _triggered return;
    _triggered = true;
    
    var enemy_count = instance_number(obj_enemy_statue);
    if enemy_count < _max_enemies && random(1.0) < _danger_chance {
        global.pause_player_controls = true;
        enemy = instance_create_depth(x, y, depth - 1, obj_enemy_statue, {image_xscale: image_xscale})
        enemy.image_index = image_index
        enemy.visible = false
        dark_active = true
        dark_phase = 1;
        dark_elapsed = 0.0;
        depth = layer_get_depth("Tiles_Collision") - 1;
        array_foreach(lights, function(light) {
            light.burnout_rate = -20
            light.burnout_rate_rate = 1.5
            light.do_burnout = true
        });
        skitter_snd = audio_play_sound(snd_skitter, 5, true, 0.5*global.volume, 0, random_range(0.9, 1.1))
    }
}
