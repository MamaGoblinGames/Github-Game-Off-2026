// Inherit the parent event
event_inherited();

lit = false;
settled = true;
waslit = false;


emitter = audio_emitter_create();
audio_falloff_set_model(audio_falloff_linear_distance)
audio_emitter_falloff(emitter, 64, 320, 1);
audio_emitter_position(emitter, x, y, 0);

_playing_sound = noone;
_moving_sound = snd_exit_door_scrape; // default to nothing for now, only play for exit
is_moving = false;

var wall_lay_id = layer_get_id("Tiles_Wall");
wall_tilemap = layer_tilemap_get_id(wall_lay_id);
