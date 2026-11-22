if (!is_open && cy >= cy_hidden - 1) exit;
    
var _s = wheel_scale;
var _gs = wheel_scale * 2; // to set size of glyphs

// Draw the wheel rings scaled up
draw_sprite_ext(spr_ciper_wheel, 0, cx, cy, _s, _s, outer_angle, c_white, 1);
draw_sprite_ext(spr_ciper_wheel, 1, cx, cy, _s, _s, 0, c_white, 1);

// Draw the glyphs scaled up at the scaled radii
var _ir = inner_radius * _s;
var _or = outer_radius * _s;
//gpu_set_blendmode(bm_src_colour);
//gpu_set_blendmode_ext(bm_src_colour, bm_src_alpha);
var _highlight_col = make_color_rgb(245, 190, 120); // Light tan matching the ring
var _groove_col    = make_color_rgb(95, 48, 15);    // Dark brown matching the ring's edge
var _bevel         = 0.25 * _s;                        // 1 pixel scaled up

for (var i = 0; i < glyph_count; i++) {
    var _base_angle = 90 - (i * angle_step);
    
    var _ix = cx + lengthdir_x(_ir, _base_angle);
    var _iy = cy + lengthdir_y(_ir, _base_angle);
    
    var _oa = _base_angle + outer_angle;
    var _ox = cx + lengthdir_x(_or, _oa);
    var _oy = cy + lengthdir_y(_or, _oa);

    // Light lip (bottom-right offset)
    gpu_set_fog(true, _highlight_col, 0, 0);
    draw_sprite_ext(spr_glyph, i, _ix + _bevel, _iy + _bevel, _gs, _gs, _base_angle - 90, c_white, 0.45);
    draw_sprite_ext(spr_glyph, i, _ox + _bevel, _oy + _bevel, _gs, _gs, _oa - 90, c_white, 0.45);

    // Dark carved groove
    gpu_set_fog(true, _groove_col, 0, 0);
    draw_sprite_ext(spr_glyph, i, _ix, _iy, _gs, _gs, _base_angle - 90, c_white, 0.75);
    draw_sprite_ext(spr_glyph, i, _ox, _oy, _gs, _gs, _oa - 90, c_white, 0.75);
}

gpu_set_fog(false, c_white, 0, 0);