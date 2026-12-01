event_inherited();
vx = 5;
vy = 0;

_moving_sound = snd_exit_door_scrape;
_playing_sound = noone;

function open() {
    move_elapsed  = 0;
    is_moving     = true;
    layer_set_visible(layer_get_id("Camera_Shake"), true);
    _playing_sound = audio_play_sound(_moving_sound, 100, true, 0.5 * global.volume, 0, 0.7);
}

move_start_x  = x;
move_target_x = x + 32;
move_duration = 2; // Seconds
move_elapsed  = 0;