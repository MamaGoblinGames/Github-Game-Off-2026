// Inherit the parent event
event_inherited();

_highlight_style = "box";
_tablet = noone;
_solved = false;
image_index = irandom(sprite_get_number(spr_glyph)-1)
_isShown = false;


function canInteract() {
    return !_solved;
}

function interact() {
    if (_tablet == noone) {
        _place();
    }
    else {
        _take();
    }
}

function _checkFullSolve() {
    var fully_solved = true;
    with (obj_tablet_holder) {
        fully_solved = fully_solved && _solved;
    }
    return fully_solved;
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
        //tablet.depth = depth + 1;
        tablet.place();
        
        var _sand = part_system_create(par_sand_small); 
        part_system_position(_sand, x, y);
        part_system_layer(_sand,"Instances_Lit")
        
        if (tablet.image_index == self.image_index) {
            _solved = true;
            _isShown = true;
        }
        
        _tablet = tablet;
        
        if (_solved && _checkFullSolve()) {
            with (obj_exit_door) {
                toggle();
            }
        }
        
        return true;
    }
    return false;
}
function _take() {
    if (_tablet == noone || _solved == true) {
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
