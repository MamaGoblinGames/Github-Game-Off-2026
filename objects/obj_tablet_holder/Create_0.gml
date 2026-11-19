// Inherit the parent event
event_inherited();

_highlight_style = "box";
_tablet = noone;
image_index = random_range(0, sprite_get_number(spr_glyph))

//function interact(tablet) {
    //if (_tablet == noone && tablet && tablet != noone) {
        //_tablet = tablet;
        //tablet.x = x;
        //tablet.y = y;
    //}
//}

function interact() {
    if (_tablet == noone) {
        _place();
    }
    else {
        _take();
    }
}


function _place() {
    if _tablet != noone {
        return false;
    }
    
    var tablet = noone;
    with (obj_player) {
        tablet = removeFirstTabletFromInventory();
    }
    if (tablet != noone) {
        tablet.x = x;
        tablet.y = y;
        tablet.depth = depth - 1;
        tablet.place();
        _tablet = tablet;
        return true;
    }
    return false;
}
function _take() {
    if _tablet == noone {
        return false;
    }
    with (obj_player) {
        if(addTabletToInventory(other._tablet)) {
            other._tablet = noone;
            return true;
        }
    }
    return false;
}

function isEmpty() {
    return _tablet == noone;
}
