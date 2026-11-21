// Inherit the parent event
event_inherited();

home_x = x;
home_y = y;

move_speed = 1;
goal_x = home_x;
goal_y = home_y;
_moving = false;
_playing_sound = noone;
_moving_sound = noone; // default to nothing for now, only play for exit


function toggle() {
    // stop the sound if it's already playing
    if (_playing_sound) {
        audio_stop_sound(_playing_sound);
    }
    // play the scraping sound
    _playing_sound = audio_play_sound(snd_exit_door_scrape, 100, true, 3, 0, 0.7);
    if(x == home_x && y == home_y)
    {
        goal_x = home_x + move_x;
        goal_y = home_y + move_y;
    }
    else
    {
        goal_x = home_x;
        goal_y = home_y;
    }
}