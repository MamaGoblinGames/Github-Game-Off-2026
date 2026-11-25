// Inherit the parent event
event_inherited();


move_speed = 1.3;
var coll_lay_id = layer_get_id("Tiles_Collision");
coll_tilemap = layer_tilemap_get_id(coll_lay_id);
var wall_lay_id = layer_get_id("Tiles_Wall");
wall_tilemap = layer_tilemap_get_id(wall_lay_id);
global.facing = 1;
_interactable_objects = tag_get_asset_ids("interactable", asset_object);
_colliders = tag_get_asset_ids("solid", asset_object);
array_push(_colliders, wall_tilemap, coll_tilemap);

footstep_sounds = [
    snd_footstep_1, snd_footstep_2, snd_footstep_3, snd_footstep_4, snd_footstep_5,
    snd_footstep_6, snd_footstep_7, snd_footstep_8, snd_footstep_9, snd_footstep_10
];
footstep_snd  = -1;
last_footstep = -1;

if (!instance_exists(obj_cipher_wheel)) {
    cipher_wheel = instance_create_depth(0, 0, 0, obj_cipher_wheel);
} else {
    cipher_wheel = instance_find(obj_cipher_wheel, 0);
}

#macro CAMERA_SPEED_FACTOR 1.0

_inventory = {
    maxTablets: 3,
    tablets: array_create(0),
}

function _reindexTabletInventory() {
    array_foreach(_inventory.tablets, function(_tablet, index) {
        _tablet.inventoryPos = index;
    });
}
ambient_light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    radius:24, image_blend:make_colour_rgb(102, 102, 102), waver_noise:0, waver_amplitude:0, stops_walls:false})

function addTabletToInventory(tablet_inst) {
    if (array_length(_inventory.tablets) < _inventory.maxTablets) {
        array_push(_inventory.tablets, tablet_inst);
        tablet_inst.pickUp();
        _reindexTabletInventory();
        show_debug_message($"added tablet to inventory: {tablet_inst}")
        return true;
    } else {
        show_debug_message("could not add to inventory")
        return false;
    }
}

function removeFirstTabletFromInventory() {
    if(array_length(_inventory.tablets) > 0) { 
        var tablet = array_shift(_inventory.tablets);
        _reindexTabletInventory();
        return tablet;
    }
    return noone;
}

function inspectFirstTabletInInventory() {
    if(array_length(_inventory.tablets) > 0) {
        var firstTablet = array_first(_inventory.tablets);
        firstTablet.inspect();
    }
    return noone;
}

