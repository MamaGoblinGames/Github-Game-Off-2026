// Inherit the parent event
event_inherited();

follow_speed = 0.1;
_status = "on ground";
inventoryPos = -1;
depth = obj_player.depth + 5;
image_index = irandom(sprite_get_number(spr_tablet)-1)

_zoomed_sprite = spr_tablet_zoomed;
glyph_index = image_index;
type = "glyph";


function canInteract() {
    return _status == "on ground";
}
function canPickup () {
    return _status == "on ground" || _status == "placed";
}
function canInspect() {
    return _status == "on ground" || _status == "picked up";
}
function isPickedUp() {
    return _status == "picked up";
}

function interact() {
    with obj_player {
        if (addTabletToInventory(other)) {
            other.pickUp();
        }
    }
}
function inspect() {
    var myId = id;
    obj_tablet_zoomed.toggle(myId, _zoomed_sprite);
}

function pickUp() {
    if (canPickup()) {
        _status = "picked up";
        audio_play_sound(snd_tablet_pickup, 0.2, false, random_range(0.9, 1)*global.volume, 0.2, random_range(0.9, 1));
    }
}

function putDown() {
    if (_status == "picked up") {
        _status = "on ground";
        audio_play_sound(snd_tablet_pickup, 0.2, false, random_range(0.25, 0.35)*global.volume, 0.25, random_range(0.7, 0.8));
        inventoryPos = -1;
    }
}

function place(holder) {
    if (_status == "picked up") {
        _status = "placed";
        audio_play_sound(snd_tablet_place, 0.2, false, random_range(0.9, 1)*global.volume, 0, random_range(0.8, 0.9));
    }
}