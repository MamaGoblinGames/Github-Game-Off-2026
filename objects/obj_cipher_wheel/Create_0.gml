_help_text_id = layer_text_get_id("ControlsUILayer", "ControlsHelpUI");
_original_text = "";

wheel_scale = 3.5;
is_open = false;
cx = display_get_gui_width() * 0.5;
cy_shown  = display_get_gui_height() * 0.5;
cy_hidden = display_get_gui_height() + (sprite_get_height(spr_ciper_wheel) * wheel_scale * 0.5) + 20;
cy = cy_hidden; // Start off-screen

// Glyph configuration
glyph_count  = sprite_get_number(spr_glyph);
angle_step   = 360 / glyph_count;
inner_radius = 38; // Distance from center to inner glyphs
outer_radius = 72; // Distance from center to outer glyphs

// Outer ring rotation state
outer_angle   = 0;
target_angle  = 0;

key_hold_timer = 0;
key_initial_delay = 18; // Frames before repeating starts
key_repeat_rate   = 5;  // Frames between each step while held

function currentShift() {
    var _steps = round(target_angle / angle_step);
    return ((_steps mod glyph_count) + glyph_count) mod glyph_count;
}

function inlay(_ix, _iy, _s, i, _base_angle) {
    var _recess_col = make_color_rgb(70, 35, 10); // Dark burnt-brown matching the ring
    var _bevel_px   = 1 * _s;                     // 1 pixel scaled to match your pixel art
    
    // 1. Carved recess (dark shadow slightly offset to the top-left)
    draw_sprite_ext(spr_glyph, i, _ix - _bevel_px, _iy - _bevel_px, _s, _s, _base_angle - 90, _recess_col, 0.65);
    
    // 2. Main cyan glyph (normal blend, slightly softened so it sits in the ring)
    draw_sprite_ext(spr_glyph, i, _ix, _iy, _s, _s, _base_angle - 90, c_white, 0.9);
}