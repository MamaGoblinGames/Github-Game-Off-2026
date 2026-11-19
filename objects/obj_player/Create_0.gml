// Inherit the parent event
event_inherited();

move_speed = 1;
var _lay_id = layer_get_id("Tiles_Collision");
wall_tilemap = layer_tilemap_get_id(_lay_id);
global.facing = 1;
_interactable_objects = tag_get_asset_ids("interactable", asset_object);

_inventory = {
    maxTablets: 3,
    tablets: array_create(0),
}

ambient_light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    radius:24, image_blend:make_colour_rgb(102, 102, 102)})

function addTabletToInventory(tablet_inst) {
    if (tablet_inst.canPickup() && array_length(_inventory.tablets) < _inventory.maxTablets) {
        array_push(_inventory.tablets, tablet_inst)
        tablet_inst.pickUp(array_length(_inventory.tablets))
        show_debug_message($"added tablet to inventory: {tablet_inst}")
        return true;
    } else {
        show_debug_message("could not add to inventory")
        return false;
    }
}

function removeTabletFromInventory(tablet_inst) {
    
}

