// Smoothly slide up or down
var _target_y = is_open ? cy_shown : cy_hidden;
cy = lerp(cy, _target_y, 0.2); // Increase for faster snap, decrease for slower slide

// Only allow rotating while the wheel is open
if (is_open && !global.pause_player_controls) {
    var _dir = keyboard_check(ord("A")) - keyboard_check(ord("D"));

    if (_dir != 0) {
        if (key_hold_timer == 0) {
            audio_play_sound(snd_metal_scrape_long, 1, false, global.volume * random_range(1.0, 1.3), random_range(1.1, 1.3), _dir == 1 ? random_range(1.07, 1.1) : random_range(0.93, 1.07));
            // First press
            target_angle += _dir * angle_step;
            key_hold_timer = key_initial_delay;
            
        } else {
            key_hold_timer--;
            if (key_hold_timer == 0) {
                audio_play_sound(snd_metal_scrape_long, 1, false, global.volume * random_range(0.7, 0.9), random_range(1.2, 1.3), _dir == 1 ? random_range(1.07, 1.1) : random_range(0.93, 1.07));
                target_angle += _dir * angle_step;
                key_hold_timer = key_repeat_rate;
            }
        }
    } else {
        key_hold_timer = 0;
        //audio_stop_sound(snd_metal_scrape_long);
    }
    
    // Smoothly ease into the new notch
    outer_angle += angle_difference(target_angle, outer_angle) * 0.25;
}

// Smoothly ease into the new notch
outer_angle += angle_difference(target_angle, outer_angle) * 0.25;