function pause() {
    paused = true
    with (obj_pausable_parent) pause()
}

function unpause() {
    paused = false
    with (obj_pausable_parent) unpause()
}

#macro LIGHT_SHADER shd_light_smooth

global.lighting_surface = surface_create(room_width, room_height)

shadow_colors = [
    {r:0.05, g:0.0, b:0.01, a:1.0},  // Brighter red-maroon
    {r:0.03, g:0.0, b:0.01, a:1.0},  // Darker red-maroon
    {r:0.05, g:0.01, b:0.0, a:1.0},  // Brighter orange
    {r:0.03, g:0.01, b:0.0, a:1.0},  // Darker orange
    {r:0.015, g:0.005, b:0.0, a:1.0},// Darkest orange
    {r:0.03, g:0.02, b:0.0, a:1.0},  // Sandy yellow-orange
    {r:0.0, g:0.02, b:0.01, a:1.0},  // Teal/watery
    {r:0.02, g:0.01, b:0.02, a:1.0}, // Neutral?
    {r:0.01, g:0.01, b:0.01, a:1.0}, // Neutral
    {r:0.02, g:0.0, b:0.02, a:1.0},  // I read somewhere that shadows should be purple
    {r:0.0, g:0.0, b:0.0, a:1.0},    // Pitch black
    {r:0.0, g:0.0, b:0.0, a:0.0},    // Oppressive dark
    {r:0.05, g:0.0, b:0.0, a:1.0},   // R
    {r:0.0, g:0.05, b:0.0, a:1.0},   // G
    {r:0.0, g:0.0, b:0.05, a:1.0},   // B
    {r:0.1, g:0.1, b:0.1, a:1.0},    // Decorative lights
    {r:1.0, g:1.0, b:1.0, a:1.0},    // Full bright
]
shadow_color_names = [
    "Brighter red-maroon",
    "Darker red-maroon",
    "Brighter orange",
    "Darker orange",
    "Darkest orange",
    "Sandy yellow-orange",
    "Teal/watery",
    "Neutral?",
    "Neutral",
    "I read somewhere that shadows should be purple",
    "Pitch black",
    "Oppressive dark",
    "R",
    "G",
    "B",
    "Decorative lights",
    "Full bright"
]
shadow_color_id = 0
global.shadow_color = shadow_colors[0]