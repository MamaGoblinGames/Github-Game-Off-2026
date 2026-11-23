if (!is_open && cy >= cy_hidden - 1) exit;
    
var _s = wheel_scale; // overall scale
var _ogs = wheel_scale * 2; // outer glyphs scale
var _igs = _ogs * 0.6; // inner glyph scale

// Draw the wheel rings scaled up
draw_sprite_ext(spr_cipher_wheel, 0, cx, cy, _s, _s, outer_angle, c_white, 1);
draw_sprite_ext(spr_cipher_wheel, 1, cx, cy, _s, _s, 0, c_white, 1);

// Draw the glyphs scaled up at the scaled radii
var _ir = inner_radius * _s;
var _or = outer_radius * _s;
var _highlight_col = make_color_rgb(245, 190, 120); // Light tan matching the ring
var _groove_col = make_color_rgb(95, 48, 15); // Dark brown matching the ring's edge
var _bevel = 0.25 * _s;  // 1 pixel scaled up

for (var i = 0; i < glyph_count; i++) {
    var _base_angle = 90 - (i * angle_step);
    
    var _ix = cx + lengthdir_x(_ir, _base_angle);
    var _iy = cy + lengthdir_y(_ir, _base_angle);
    
    var _oa = _base_angle + outer_angle;
    var _ox = cx + lengthdir_x(_or, _oa);
    var _oy = cy + lengthdir_y(_or, _oa);

    // Light lip (bottom-right offset)
    gpu_set_fog(true, _highlight_col, 0, 0);
    draw_sprite_ext(spr_glyph, i, _ix + _bevel, _iy + _bevel, _igs, _igs, _base_angle - 90, c_white, 0.45);
    draw_sprite_ext(spr_glyph, i, _ox + _bevel, _oy + _bevel, _ogs, _ogs, _oa - 90, c_white, 0.45);

    // Dark carved groove
    gpu_set_fog(true, _groove_col, 0, 0);
    draw_sprite_ext(spr_glyph, i, _ix, _iy, _igs, _igs, _base_angle - 90, c_white, 0.75);
    draw_sprite_ext(spr_glyph, i, _ox, _oy, _ogs, _ogs, _oa - 90, c_white, 0.75);
}

gpu_set_fog(false, c_white, 0, 0);