var _sound = ambient_snd[irandom(array_length(ambient_snd) - 1)];
var _spawn_x = obj_player.x + random_range(-300, 300);
var _spawn_y = obj_player.y + random_range(-300, 300);

audio_play_sound_at(_sound, _spawn_x, _spawn_y, 0, 100, 400, 1, false, 3, random_range(0.1, 0.3) * global.volume, 0, random_range(0.9, 1.1));


alarm[0] = irandom_range(30, 60) * game_get_speed(gamespeed_fps);