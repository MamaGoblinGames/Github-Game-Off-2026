// Inherit the parent event
event_inherited();

follow_speed = 0.1;
_status = "on ground";
inventoryPos = 0;
depth = obj_player.depth + 5;

_zoomed_sprite = spr_tablet_zoomed;
glyph_index = image_index;
type = "glyph";


function canInteract() {
    return _status == "on ground";
}
function canPickup () {
    return _status == "on ground" || _status == "placed";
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
    with obj_tablet_zoomed {
        toggle(myId, other._zoomed_sprite);
    }
}

function pickUp() {
    if (canPickup()) {
        _status = "picked up";
        audio_play_sound(snd_tablet_pickup, 0.2, false, random_range(0.9, 1), 0.2, random_range(0.9, 1));
    }
}

function putDown() {
    if (_status == "picked up") {
        _status = "on ground";
        audio_play_sound(snd_tablet_place, 0.2, false, random_range(0.5, 0.8), 0, random_range(0.9, 1));
    }
}

function place(holder) {
    if (_status == "picked up") {
        _status = "placed";
        audio_play_sound(snd_tablet_place, 0.2, false, random_range(0.9, 1), 0, random_range(0.8, 0.9));
    }
}