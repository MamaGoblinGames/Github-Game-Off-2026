event_inherited()

// Update tilemap_id if not set
if tilemap_id == 0 tilemap_id = layer_tilemap_get_id(tilemap_name)

// Generate waver offsets
waver_offsets = []
for (var i = 0; i < subdivision; i++) {
    waver_offsets[i] = random_range(0, 2*pi)
}

/// @description init shadow casting
vertex_format_begin()
vertex_format_add_position()
vertex_format_add_color()
VertexFormat = vertex_format_end()

VBuffer = vertex_create_buffer()

LightPosRadius = shader_get_uniform(LIGHT_SHADER, "u_fLightPositionRadius")
ShadowColour = shader_get_uniform(LIGHT_SHADER, "u_fShadowColour")

// Handy values for later
max_radius = radius + waver_noise + waver_amplitude * subdivision
last_x = x
last_y = y
shadow_dirty = true
flicker_value = 0
shown = true;

// Store original values
base_burnout_rate = burnout_rate
base_radius = radius
function relight() {
    burnout_rate = base_burnout_rate
    radius = min(radius + 5, base_radius)
    shadow_dirty = true
}