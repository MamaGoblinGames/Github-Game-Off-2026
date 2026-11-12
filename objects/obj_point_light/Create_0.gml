event_inherited()

// Update tilemap_id if not set
if tilemap_id == 0 tilemap_id = layer_tilemap_get_id(tilemap_name)

// Generate flicker offsets
flicker_offsets = []
for (var i = 0; i < subdivision; i++) {
    flicker_offsets[i] = random_range(0, 2*pi)
}

/// @description init shadow casting
vertex_format_begin()
vertex_format_add_position()
vertex_format_add_color()
VertexFormat = vertex_format_end()

VBuffer = vertex_create_buffer()

LightPosRadius = shader_get_uniform(LIGHT_SHADER, "u_fLightPositionRadius")
ShadowColour = shader_get_uniform(LIGHT_SHADER, "u_fShadowColour")