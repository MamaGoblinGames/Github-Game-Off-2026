function pause() {
    paused = true
    with (obj_pausable_parent) pause()
}

function unpause() {
    paused = false
    with (obj_pausable_parent) unpause()
}

global.lighting_surface = surface_create(room_width, room_height)

shadow_colors = [
    {r:0.05, g:0.0, b:0.01, a:1.0},
    {r:0.05, g:0.01, b:0.0, a:1.0},
    {r:0.03, g:0.02, b:0.0, a:1.0},
    {r:0.0, g:0.01, b:0.03, a:1.0},
    {r:0.02, g:0.01, b:0.02, a:1.0},
    {r:0.02, g:0.0, b:0.03, a:1.0},
    {r:0.0, g:0.0, b:0.0, a:1.0}
]
shadow_color_id = 0
global.shadow_color = shadow_colors[0]