function ProjectShadow(){
    /// @description cast a shadow of this line segment from the point light, courtesy of https://gamemaker.io/de/blog/realtime-2d-lighting
    /// @param VB Vertex buffer
    /// @param Ax  x1
    /// @param Ay  y1
    /// @param Bx  x2
    /// @param By  y2
    /// @param Lx  Light x
    /// @param Ly  Light Y
    
    var _vb = argument0;
    var _Ax = argument1;
    var _Ay = argument2;
    var _Bx = argument3;
    var _By = argument4;
    var _Lx = argument5;
    var _Ly = argument6;
    
    // shadows are infinite - almost, just enough to go off screen
    var SHADOW_LENGTH = 20000;
    
    var Adx,Ady,Bdx,Bdy,len
    
    // get unit length to point 1
    Adx = _Ax-_Lx;      
    Ady = _Ay-_Ly;      
    len = (1.0*SHADOW_LENGTH)/sqrt( (Adx*Adx)+(Ady*Ady) );      // unit length scaler * Shadow length
    Adx = _Ax + Adx * len;
    Ady = _Ay + Ady * len;
    
    // get unit length to point 2
    Bdx = _Bx-_Lx;      
    Bdy = _By-_Ly;      
    len = (1.0*SHADOW_LENGTH) / sqrt( (Bdx*Bdx)+(Bdy*Bdy) );    // unit length scaler * Shadow length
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