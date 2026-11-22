// Toggle open/closed
if (keyboard_check_pressed(vk_shift)) {
    is_open = !is_open;
    if (is_open) {
        obj_game.pause_all();
         _original_text = layer_text_get_text(_help_text_id);
        layer_text_text(_help_text_id, "[a] rotate left  |  [d] rotate right  |  [shift] close");
    }
    else {
        obj_game.unpause_all();
        layer_text_text(_help_text_id, _original_text);
    }
}

// Smoothly slide up or down
var _target_y = is_open ? cy_shown : cy_hidden;
cy = lerp(cy, _target_y, 0.2); // Increase for faster snap, decrease for slower slide

// Only allow rotating while the wheel is open
if (is_open) {
    var _dir = keyboard_check(ord("A")) - keyboard_check(ord("D"));

    if (_dir != 0) {
        audio_play_sound(snd_cipher_wheel_rotate, 1, false, random_range(0.2, 0.3), 0, _dir == 1 ? random_range(1.47, 1.5) : random_range(1.43, 1.47));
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
        audio_stop_sound(snd_cipher_wheel_rotate);
    }
    
    // Smoothly ease into the new notch
    outer_angle += angle_difference(target_angle, outer_angle) * 0.25;
}

// Smoothly ease into the new notch
outer_angle += angle_difference(target_angle, outer_angle) * 0.25;