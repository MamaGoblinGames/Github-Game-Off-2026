state = "closed"       // "closed", "opening", "open", "closing"
anim_progress = 0      // 0 = hidden (bottom), 1 = fully shown
anim_speed = 0.08      // Set somewhere between 0.05 (slower) and 0.15 (faster)
slide_distance = 240   // Pixels below resting spot
y_offset = slide_distance

selected_tablet = noone
_glyph_index = image_index

function toggle(_new_sel_tablet, _new_spr) {
    if (_new_sel_tablet && _new_sel_tablet.canInspect() && state == "closed" || state == "closing") {
        if (_new_spr && _new_spr != noone) {
            sprite_index = _new_spr;
        }
        _open(_new_sel_tablet);
    }
    else if (state == "open" || state == "opening") {
        _close();
    }
}

function _open(_new_sel_tablet) {
    selected_tablet = _new_sel_tablet
    _glyph_index = selected_tablet.glyph_index
    draw_self()
    state = "opening"
    anim_progress = 0
    y_offset = slide_distance
    obj_game.pause_all()
    if (selected_tablet.canPickup()) {
        global.controls_text.set("[e] pick up  |  [esc] close");
    }
    else if (selected_tablet.isPickedUp()) {
        global.controls_text.set("[q] drop  |  [esc] close");
    }
    else {
        global.controls_text.set("[esc] close");
    }
}
function _close() {
    global.controls_text.reset();
    state = "closing"
    selected_tablet = noone
}