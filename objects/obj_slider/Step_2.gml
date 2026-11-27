var dx = x - old_x;
var dy = y - old_y;

moved = abs(dx) > 0.1 || abs(dy) > 0.1;

if moved && !_moving { // starting to move
    _moving = true;
    if (_playing_sound == noone && _moving_sound != noone) {
        // play the scraping sound
        _playing_sound = audio_play_sound(_moving_sound, 100, true, 0.5 * global.volume, 0, 0.7);
    }
}
else if not moved && _moving { // stopped moving
    _moving = false;
    if (_playing_sound != noone) {
        audio_stop_sound(_playing_sound);
        _playing_sound = noone;
    }
}
