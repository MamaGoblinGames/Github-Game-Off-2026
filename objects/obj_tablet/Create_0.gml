// Inherit the parent event
event_inherited();

follow_speed = 0.1;
_status = "on ground";
inventoryPos = 0;
glyph_index = image_index;
is_highlighted = false;

function canPickup () {
    return _status == "on ground" || _status == "placed";
}

function pickUp (invPos) {
    if (canPickup()) {
        inventoryPos = invPos;
        _status = "picked up";
    }
}