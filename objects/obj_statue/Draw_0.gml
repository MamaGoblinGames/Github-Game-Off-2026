draw_self();

if (dark_phase != 0 && dark_radius > 0) {
    // Center the darkness on the statue's visual bounding box
    var _cx = (bbox_left + bbox_right + 1) * 0.5;
    var _cy = (bbox_top + bbox_bottom + 1) * 0.5;
    var _w  = bbox_right - bbox_left + 1;
    var _h  = bbox_bottom - bbox_top + 1;

    // Half-size: covers the statue + ~1x the statue's size around it
    var _half_w = _w * 1.5;
    var _half_h = _h * 1.5;

    shader_set(shd_dark_radiate);
    shader_set_uniform_f(u_dark_radius, dark_radius);
    shader_set_uniform_f(u_dark_softness, 0.18);
    shader_set_uniform_f(u_dark_time, current_time * 0.001);
    
    var _x1 = _cx - _half_w;
    var _y1 = _cy - _half_h;
    var _x2 = _cx + _half_w;
    var _y2 = _cy + _half_h;
    
    draw_primitive_begin(pr_trianglelist);
    // Triangle 1
    draw_vertex_texture_color(_x1, _y1, 0, 0, dark_color, dark_alpha);
    draw_vertex_texture_color(_x2, _y1, 1, 0, dark_color, dark_alpha);
    draw_vertex_texture_color(_x1, _y2, 0, 1, dark_color, dark_alpha);
    // Triangle 2
    draw_vertex_texture_color(_x2, _y1, 1, 0, dark_color, dark_alpha);
    draw_vertex_texture_color(_x2, _y2, 1, 1, dark_color, dark_alpha);
    draw_vertex_texture_color(_x1, _y2, 0, 1, dark_color, dark_alpha);
    draw_primitive_end();
    
    shader_reset();
}