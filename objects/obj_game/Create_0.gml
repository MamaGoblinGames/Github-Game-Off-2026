function pause() {
    paused = true
    with (obj_pausable_parent) pause()
}

function unpause() {
    paused = false
    with (obj_pausable_parent) unpause()
}

#macro LIGHT_SHADER shd_light_smooth
#macro SHADOW_RANGE_MULT 7.6

global.shadow_res_scale = 0.5
global.lighting_surface = surface_create(
    ceil(camera_get_view_width(view_camera[0])*global.shadow_res_scale),
    ceil(camera_get_view_height(view_camera[0])*global.shadow_res_scale)
)
global.light_redraw = true
global.walls_changed = false
global.soft_shadows = true
global.light_update_interval = 2
global.lighting_frame = 0

shadow_colors = [
    {r:0.5, g:0.0, b:0.1, a:1.0},   // Brighter red-maroon
    {r:0.3, g:0.0, b:0.1, a:1.0},   // Darker red-maroon
    {r:0.5, g:0.1, b:0.0, a:1.0},   // Brighter orange
    {r:0.3, g:0.1, b:0.0, a:1.0},   // Darker orange
    {r:0.15, g:0.05, b:0.0, a:1.0}, // Darkest orange
    {r:0.3, g:0.2, b:0.0, a:1.0},   // Sandy yellow-orange
    {r:0.0, g:0.2, b:0.1, a:1.0},   // Teal/watery
    {r:0.2, g:0.1, b:0.2, a:1.0},   // Neutral?
    {r:0.1, g:0.1, b:0.1, a:1.0},   // Neutral
    {r:0.2, g:0.0, b:0.2, a:1.0},   // I read somewhere that shadows should be purple
    {r:0.0, g:0.0, b:0.0, a:1.0},   // Pitch black
    {r:0.0, g:0.0, b:0.0, a:0.0},   // Oppressive dark
    {r:0.5, g:0.0, b:0.0, a:1.0},   // R
    {r:0.0, g:0.5, b:0.0, a:1.0},   // G
    {r:0.0, g:0.0, b:0.5, a:1.0},   // B
    {r:0.5, g:0.5, b:0.5, a:1.0},   // Decorative lights
    {r:1.0, g:1.0, b:1.0, a:1.0},   // Full bright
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

ShadowColour = shader_get_uniform(shd_add_color, "u_fShadowColour")

if debug_mode {
    avg_fps = 0
    avg_fps_real = 0
    avg_fps_display = 0
    avg_fps_real_display = 0
    fps_frame = 0
    fps_display_interval = 60
}