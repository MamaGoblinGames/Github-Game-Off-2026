event_inherited()

wheel_scale = 3.5;
is_open = false;
cx = display_get_gui_width() * 0.5;
cy_shown  = display_get_gui_height() * 0.5;
cy_hidden = display_get_gui_height() + (sprite_get_height(spr_cipher_wheel) * wheel_scale * 0.5) + 20;
cy = cy_hidden; // Start off-screen

// Glyph configuration
glyph_count  = sprite_get_number(spr_glyph);
angle_step   = 360 / glyph_count;
inner_radius = 44; // Distance from center to inner glyphs
outer_radius = 72; // Distance from center to outer glyphs

// Outer ring rotation state
outer_angle   = 0;
target_angle  = 0;

key_hold_timer = 0;
key_initial_delay = 18; // Frames before repeating starts
key_repeat_rate   = 10;  // Frames between each step while held

function currentShift() {
    var _steps = round(target_angle / angle_step);
    return ((_steps mod glyph_count) + glyph_count) mod glyph_count;
}