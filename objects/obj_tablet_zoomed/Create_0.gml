state = "closed"       // "closed", "opening", "open", "closing"
anim_progress = 0      // 0 = hidden (bottom), 1 = fully shown
anim_speed = 0.08      // Set somewhere between 0.05 (slower) and 0.15 (faster)
slide_distance = 240   // Pixels below resting spot
y_offset = slide_distance
layer_set_visible("TabletUILayer", true) // show layer on create

function open() {
    if state == "closed" || state == "closing" {
        state = "opening"
        anim_progress = 0
        y_offset = slide_distance
        with obj_game pause_all()
    }
}
function close() {
    if (state == "open" || state == "opening") {
        state = "closing"
    }
}
function toggleOpen() {
    if state == "open" || state == "opening" close()
        else if state == "closed" || state == "closing" open()
}