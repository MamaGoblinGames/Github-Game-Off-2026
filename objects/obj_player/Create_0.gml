// Inherit the parent event
event_inherited();

move_speed = 1;
var _lay_id = layer_get_id("Tiles_Collision");
my_tilemap = layer_tilemap_get_id(_lay_id);
global.facing = 1;
_interactable_objects = tag_get_asset_ids("interactable", asset_object);