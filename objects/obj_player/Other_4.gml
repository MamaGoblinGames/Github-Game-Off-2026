global.bug_anger = 0
bug_timer = 0

if (!instance_exists(obj_cipher_wheel)) {
    cipher_wheel = instance_create_depth(0, 0, 0, obj_cipher_wheel);
} else {
    cipher_wheel = instance_find(obj_cipher_wheel, 0);
}

var coll_lay_id = layer_get_id("Tiles_Collision");
coll_tilemap = layer_tilemap_get_id(coll_lay_id);
var wall_lay_id = layer_get_id("Tiles_Wall");
wall_tilemap = layer_tilemap_get_id(wall_lay_id);
_interactable_objects = tag_get_asset_ids("interactable", asset_object);
_colliders = tag_get_asset_ids("solid", asset_object);
array_push(_colliders, wall_tilemap, coll_tilemap);

_inventory.tablets = array_create(0)

ambient_light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    radius:14, image_blend:make_colour_rgb(102, 102, 102), waver_noise:0, waver_amplitude:0, stops_walls:false})

// Add vignette layer for later
vignette = fx_create("_filter_vignette")
vignette_layer = layer_create(-1000, "Vignette")
v_params = fx_get_parameters(vignette)
v_params.g_VignetteEdges = [1.2, 1.2]
fx_set_parameters(vignette, v_params)
layer_set_fx(vignette_layer, vignette)