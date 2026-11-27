function ProjectShadow(){
    /// @description cast a shadow of this line segment from the point light, courtesy of https://gamemaker.io/de/blog/realtime-2d-lighting
    /// @param VB Vertex buffer
    /// @param Ax  x1
    /// @param Ay  y1
    /// @param Bx  x2
    /// @param By  y2
    /// @param Lx  Light x
    /// @param Ly  Light Y
    /// @param SL  Shadow length
    
    var _vb = argument0;
    var _Ax = argument1;
    var _Ay = argument2;
    var _Bx = argument3;
    var _By = argument4;
    var _Lx = argument5;
    var _Ly = argument6;
    var _SL = argument7;
    
    var Adx,Ady,Bdx,Bdy,len
    
    // get unit length to point 1
    Adx = _Ax-_Lx;
    Ady = _Ay-_Ly;
    len = _SL/sqrt((Adx*Adx)+(Ady*Ady));    // unit length scaler * Shadow length
    Adx = _Ax + Adx * len;
    Ady = _Ay + Ady * len;
    
    // get unit length to point 2
    Bdx = _Bx-_Lx;
    Bdy = _By-_Ly;
    len = _SL/sqrt((Bdx*Bdx)+(Bdy*Bdy));    // unit length scaler * Shadow length
    Bdx = _Bx + Bdx * len;
    Bdy = _By + Bdy * len;
    
    
    // now build a quad
    vertex_position(_vb, _Ax,_Ay);
    vertex_argb(_vb, $ff000000);
    vertex_position(_vb, _Bx,_By);
    vertex_argb(_vb, $ff000000);
    vertex_position(_vb, Adx,Ady);
    vertex_argb(_vb, $ff000000);
    
    vertex_position(_vb, _Bx,_By);
    vertex_argb(_vb, $ff000000);
    vertex_position(_vb, Adx,Ady);
    vertex_argb(_vb, $ff000000);
    vertex_position(_vb, Bdx,Bdy);
    vertex_argb(_vb, $ff000000);
}

function SignTest() {
    /// @description which side of a line is the point on, courtesy of https://gamemaker.io/de/blog/realtime-2d-lighting
    /// @param Ax 
    /// @param Ay 
    /// @param Bx
    /// @param By
    /// @param Lx
    /// @param Ly
    
    var _Ax = argument0;
    var _Ay = argument1;
    var _Bx = argument2;
    var _By = argument3;
    var _Lx = argument4;
    var _Ly = argument5;
    
    return ((_Bx - _Ax) * (_Ly - _Ay) - (_By - _Ay) * (_Lx - _Ax));
}

function get_point_light_level(_x, _y, _casters = global.shadow_casters) {
    var _total = 0;
    
    with (obj_point_light) {
        if (radius <= 0 or not stops_walls or not shown) continue;

        var _dist = point_distance(_x, _y, x, y);
        if (_dist >= radius) continue;

        // Shadow check: skip if a wall blocks line of sight
        if (collision_line(_x, _y, x, y, _casters, false, true) != noone) continue;

        var _attenuation = 1 - (_dist / radius);
        _total += _attenuation * _attenuation;

        if (_total >= 1) return 1;
    }

    return clamp(_total, 0, 1);
}

function get_light_level(_x, _y) {
    if not buffer_exists(global.lighting_buffer) return 0;
    var cam = view_camera[0]
    var cam_x = camera_get_view_x(cam)
    var cam_y = camera_get_view_y(cam)
    var sx = _x - cam_x
    var sy = (_y - cam_y) * surface_get_width(global.lighting_surface)
    return buffer_peek(global.lighting_buffer, (sx + sy) * 4 * global.shadow_res_scale, buffer_u32)
}

function is_lit(_x, _y) {
    return get_light_level(_x, _y) > 0
}

/*
function get_point_light_level(_x, _y) {
    if surface_exists(global.lighting_surface) return surface_getpixel(global.lighting_surface, _x, _y)
    else return 0
}*/