event_inherited()

if moved && !is_moving { // starting to move
    is_moving = true;
    layer_set_visible(layer_get_id("Camera_Shake_Small"), true);
    if (_playing_sound == noone && _moving_sound != noone) {
        // play the scraping sound
        audio_emitter_position(emitter, x, y, 0);
        _playing_sound = audio_play_sound_on(emitter, _moving_sound, true, 100, 0.5 * global.volume, 0, 0.7);
    }
}
else if not moved && is_moving { // stopped moving
    is_moving = false;
    layer_set_visible(layer_get_id("Camera_Shake_Small"), false);
    if (_playing_sound != noone) {
        audio_stop_sound(_playing_sound);
        _playing_sound = noone;
    }
}
