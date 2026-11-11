function pause() {
    paused = true
    with (obj_pausable_parent) pause()
}

function unpause() {
    paused = false
    with (obj_pausable_parent) unpause()
}

global.lighting_surface = surface_create(room_width, room_height)
global.shadow_color = {r:0.05, g:0.0, b:0.01, a:1.0}