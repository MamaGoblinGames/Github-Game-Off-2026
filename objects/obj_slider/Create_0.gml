// Inherit the parent event
event_inherited();

lit = false;
settled = true;
waslit = false;

_playing_sound = noone;
_moving_sound = snd_exit_door_scrape; // default to nothing for now, only play for exit
is_moving = false;

var wall_lay_id = layer_get_id("Tiles_Wall");
wall_tilemap = layer_tilemap_get_id(wall_lay_id);
