state = "closed"       // "closed", "opening", "open", "closing"
anim_progress = 0      // 0 = hidden (bottom), 1 = fully shown
anim_speed = 0.08      // Set somewhere between 0.05 (slower) and 0.15 (faster)
slide_distance = 240   // Pixels below resting spot
y_offset = slide_distance
layer_set_visible("TabletUILayer", true) // show layer on create

selected_tablet = noone
_glyph_index = image_index
_text_id = layer_text_get_id("TabletUILayer", "Controls_Hint");
layer_text_text(_text_id, "");

function toggle(_new_sel_tablet, _new_spr) {
    if (_new_sel_tablet && _new_sel_tablet.canPickup() && state == "closed" || state == "closing") {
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
    show_debug_message($"glyph index: {_glyph_index}")
    draw_self()
    state = "opening"
    anim_progress = 0
    y_offset = slide_distance
    with obj_game pause_all()
}
function _close() {
    layer_text_text(_text_id, "");
    state = "closing"
    selected_tablet = noone
}