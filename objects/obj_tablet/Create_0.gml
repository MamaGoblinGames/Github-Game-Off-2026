// Inherit the parent event
event_inherited();

follow_speed = 0.1;
_status = "on ground";
inventoryPos = 0;
glyph_index = image_index;

function canInteract() {
    return _status == "on ground";
}
function canPickup () {
    return _status == "on ground" || _status == "placed";
}

function interact() {
    var myId = id;
    with obj_tablet_zoomed {
        open(myId);
    }
}

function pickUp() {
    if (canPickup()) {
        _status = "picked up";
    }
}

function putDown() {
    if (_status == "picked up") {
        _status = "on ground";
    }
}

function place(holder) {
    if (_status == "picked up") {
        _status = "placed";
    }
}