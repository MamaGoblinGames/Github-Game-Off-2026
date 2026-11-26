// Inherit the parent event
event_inherited();

//part_system_global_space(flame, true)
vx = 0;
vy = 0;
h_offset = 10;
v_offset = 1;

//collision
wall_tilemap = layer_tilemap_get_id("Tiles_Wall");
_colliders = tag_get_asset_ids("solid", asset_object);
array_push(_colliders, wall_tilemap);