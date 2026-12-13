// Inherit the parent event
event_inherited();

_highlight_style = "box";
_tablet = noone;
_solved = false;

spr_count = sprite_get_number(spr_glyph);
if (!variable_global_exists("available_holders")) {
    global.available_holders = [];
}
function resetGlyphOptions() {
    global.available_holders = array_create_ext(spr_count+1, function(_i) { return _i; });
}
function chooseRandomGlyph() {
    var _len = array_length(global.available_holders);
    if debug_mode show_debug_message($"available_holders1: {_len}");
    if (_len == 0) {
        global.available_holders = array_create_ext(spr_count, function(_i) { return _i; });
        if debug_mode show_debug_message($"available_holders2: {array_length(global.available_holders)}");
    }
    _len = array_length(global.available_holders);

    var _idx  = irandom(_len - 1);
    var _item = global.available_holders[_idx];
    array_delete(global.available_holders, _idx, 1);
    return _item;
}

image_index = preset_glyph;
if (image_index < 0) {
    image_index = chooseRandomGlyph();
}
else {
    array_delete(global.available_holders, image_index, 1);
}

_isShown = false; // we draw it ourselves
_decodedGlyphIndex = -1;

function canInteract() {
    return !_solved && global.controls_status.place;
}

function canInspect() {
    return false;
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

function _countSolved() {
    var count = 0;
    with (obj_tablet_holder) {
        if _solved count++;
    }
    return count;
}

function _checkSolve() {
    if debug_mode show_debug_message($"shifted {_decodedGlyphIndex}; im_ind {image_index}; cipher_ind {obj_cipher_key.image_index}");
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
        
        _tablet = tablet;
        if (_checkSolve()) {
            _solved = true;
            _numSolved = _countSolved()
            if _numSolved == 1
                audio_play_sound(snd_chime_1, 10, false, .05 * global.volume);
            if _numSolved == 2
                audio_play_sound(snd_chime_2, 10, false, .05 * global.volume);
            if _numSolved == 3
                audio_play_sound(snd_chime_3, 10, false, .05 * global.volume);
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
