// Inherit the parent event
event_inherited();

_highlight_style = "box";
_tablet = noone;
_solved = false;
image_index = irandom(sprite_get_number(spr_glyph)-1)
_isShown = false; // we draw it ourselves
_decodedGlyphIndex = -1;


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

function _checkSolve() {
    _decodedGlyphIndex = (image_index + obj_cipher_key.image_index+1) % sprite_get_number(spr_glyph);
    show_debug_message($"shifted {_decodedGlyphIndex}; im_ind {image_index}; cipher_ind {obj_cipher_key.image_index}");
    return _tablet.type == "glyph"
        &&_tablet.glyph_index == _decodedGlyphIndex;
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
        call_later(2, time_source_units_seconds, method({ ps: _sand }, function() {
            if (part_system_exists(ps)) part_system_destroy(ps);
        }));
        
        _tablet = tablet;
        if (_checkSolve()) {
            _solved = true;
            if (_checkFullSolve()) {
               with (obj_exit_door) {
                   open();
               }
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
