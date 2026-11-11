function pause() {
    with (obj_pausable_parent) pause()
}

function unpause() {
    with (obj_pausable_parent) unpause()
}

global.lighting_surface = surface_create(room_width, room_height)