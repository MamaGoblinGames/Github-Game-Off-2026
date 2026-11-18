state = "closed"       // "closed", "opening", "open", "closing"
anim_progress = 0      // 0 = hidden (bottom), 1 = fully shown
anim_speed = 0.08      // Set somewhere between 0.05 (slower) and 0.15 (faster)
slide_distance = 240   // Pixels below resting spot
y_offset = slide_distance
layer_set_visible("TabletUILayer", true) // show layer on create

selected_tablet = noone
_glyph_index = image_index

function open() {
    if selected_tablet && selected_tablet.canPickup() && (state == "closed" || state == "closing") {
        _glyph_index = selected_tablet.glyph_index
        show_debug_message($"glyph index: {_glyph_index}")
        draw_self()
        state = "opening"
        anim_progress = 0
        y_offset = slide_distance
        with obj_game pause_all()
    }
}
function close() {
    if (selected_tablet && state == "open" || state == "opening") {
        state = "closing"
        selected_tablet = noone
    }
}
function toggleOpen() {
    if state == "open" || state == "opening" close()
        else if state == "closed" || state == "closing" open()
}