// Toggle open/closed
if (keyboard_check_pressed(ord("C"))) {
    is_open = !is_open;
    if (is_open) {
        obj_game.pause_all();
        global.controls_text.set("[a] rotate left  |  [d] rotate right  |  [c] close");
        audio_stop_sound(snd_cipher_close);
        audio_play_sound(snd_cipher_open, 1, false, random_range(0.9, 1), random_range(0, 0.1), random_range(0.95, 1.05));
    }
    else {
        obj_game.unpause_all();
        global.controls_text.reset();
        audio_stop_sound(snd_cipher_open);
        audio_play_sound(snd_cipher_close, 1, false, random_range(0.9, 1), random_range(0, 0.1), random_range(0.95, 1.05));
    }
}

// Smoothly slide up or down
var _target_y = is_open ? cy_shown : cy_hidden;
cy = lerp(cy, _target_y, 0.2); // Increase for faster snap, decrease for slower slide

// Only allow rotating while the wheel is open
if (is_open) {
    var _dir = keyboard_check(ord("A")) - keyboard_check(ord("D"));

    if (_dir != 0) {
        audio_play_sound(snd_metal_scrape_long, 1, false, random_range(0.2, 0.3), random_range(0, 0.5), _dir == 1 ? random_range(1.47, 1.5) : random_range(1.43, 1.47));
        if (key_hold_timer == 0) {
            // First press
            target_angle += _dir * angle_step;
            key_hold_timer = key_initial_delay;
            
        } else {
            key_hold_timer--;
            if (key_hold_timer == 0) {
                target_angle += _dir * angle_step;
                key_hold_timer = key_repeat_rate;
            }
        }
    } else {
        key_hold_timer = 0;
        audio_stop_sound(snd_metal_scrape_long);
    }
    
    // Smoothly ease into the new notch
    outer_angle += angle_difference(target_angle, outer_angle) * 0.25;
}

// Smoothly ease into the new notch
outer_angle += angle_difference(target_angle, outer_angle) * 0.25;