#macro MOVE_SPEED 1.3
#macro CAMERA_SPEED_FACTOR 1.0

// Inherit the parent event
event_inherited();

global.pause_player_controls = true;

global.facing = 1;

footstep_sounds = [
    snd_footstep_1, snd_footstep_2, snd_footstep_3, snd_footstep_4, snd_footstep_5,
    snd_footstep_6, snd_footstep_7, snd_footstep_8, snd_footstep_9, snd_footstep_10
];
footstep_snd  = -1;
last_footstep = -1;

_inventory = {
    maxTablets: 3,
    tablets: array_create(0),
}

function _reindexTabletInventory() {
    array_foreach(_inventory.tablets, function(_tablet, index) {
        _tablet.inventoryPos = index;
    });
}

function addTabletToInventory(tablet_inst) {
    if (array_length(_inventory.tablets) < _inventory.maxTablets) {
        array_push(_inventory.tablets, tablet_inst);
        tablet_inst.pickUp();
        _reindexTabletInventory();
        if debug_mode show_debug_message($"added tablet to inventory: {tablet_inst}")
        return true;
    } else {
        if debug_mode show_debug_message("could not add to inventory")
        return false;
    }
}

function removeFirstTabletFromInventory() {
    if(array_length(_inventory.tablets) > 0 && global.controls_status.put_down) { 
        var tablet = array_shift(_inventory.tablets);
        _reindexTabletInventory();
        return tablet;
    }
    return noone;
}

function inspectFirstTabletInInventory() {
    if(array_length(_inventory.tablets) > 0 && global.controls_status.inspect) {
        var firstTablet = array_first(_inventory.tablets);
        if (firstTablet.canInspect()) {
            firstTablet.inspect();
        }
    }
    return noone;
}

