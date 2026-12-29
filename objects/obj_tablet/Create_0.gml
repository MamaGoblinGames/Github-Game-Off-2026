// Inherit the parent event
event_inherited();

_interact_text = "pick up";
_inspect_text = "view";

follow_speed = 0.1;
_status = "on ground";
inventoryPos = -1;
depth = obj_player.depth + 5;
spr_count = sprite_get_number(spr_tablet);
if (!variable_global_exists("available_glyphs")) {
    global.available_glyphs = [];
}
function resetGlyphOptions() {
    global.available_glyphs = array_create_ext(spr_count+1, function(_i) { return _i; });
}
function chooseRandomGlyph() {
    var _len = array_length(global.available_glyphs);
    if debug_mode show_debug_message($"available_glyphs1: {_len}");
    if (_len == 0) {
        global.available_glyphs = array_create_ext(spr_count, function(_i) { return _i; });
        if debug_mode show_debug_message($"available_glyphs2: {array_length(global.available_glyphs)}");
    }
    _len = array_length(global.available_glyphs);

    var _idx  = irandom(_len - 1);
    var _item = global.available_glyphs[_idx];
    array_delete(global.available_glyphs, _idx, 1);
    return _item;
}

_zoomed_sprite = spr_tablet_zoomed;

if (glyph_index < 0) {
    image_index = chooseRandomGlyph();
    glyph_index = image_index;
}
type = "glyph";

function canInteract() {
    return _status == "on ground" && global.controls_status.pick_up;
}
function canPickup () {
    return ((_status == "on ground" || _status == "placed") && global.controls_status.pick_up);
}
function canInspect() {
    return ((_status == "on ground" || _status == "picked up") && global.controls_status.inspect);
}
function isPickedUp() {
    return _status == "picked up";
}

function interact() {
    with obj_player {
        if (addTabletToInventory(other)) {
            other.pickUp();
            //TODO: I Think I can remove this because it's called in player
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
        audio_play_sound(snd_tablet_pickup, 2, false, random_range(0.4, 0.5)*global.volume, 0.2, random_range(0.9, 1));
        if instance_exists(light) {
            light.burnout_rate = -5
            light.burnout_rate_rate = 0.5
            light.do_burnout = true
            light = noone
        }
        array_foreach(gods, function(god) {
            if (instance_exists(god)) {
                god.trigger();
            }
        });
    }
}

function putDown() {
    if (_status == "picked up") {
        _status = "on ground";
        audio_play_sound(snd_tablet_pickup, 2, false, random_range(0.25, 0.35)*global.volume, 0.25, random_range(0.7, 0.8));
        inventoryPos = -1;
    }
}

function place() {
    if (_status == "picked up") {
        _status = "placed";
        audio_play_sound(snd_tablet_place, 2, false, random_range(0.4, 0.5)*global.volume, 0, random_range(0.8, 0.9));
    }
}
