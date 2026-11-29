border_rects = [];
depth = layer_get_depth("Tiles_Wall_Edge") - 1;
outer_border = [];
inner_border = [];

function WallEdge(_l, _t, _r, _b) constructor {
    l = _l
    r = _r
    t = _t
    b = _b
}

function draw_edge(edge) {
    draw_sprite_stretched(spr_wall_edge, -1, edge.l, edge.t, edge.r - edge.l, edge.b - edge.t)
}

function build_wall_borders(_layer_name, _out, _in = 0) {
    var _tm = layer_tilemap_get_id(_layer_name);
    var _w  = tilemap_get_width(_tm);
    var _h  = tilemap_get_height(_tm);
    var _tw = tilemap_get_tile_width(_tm);
    var _th = tilemap_get_tile_height(_tm);
    var _ox = tilemap_get_x(_tm);
    var _oy = tilemap_get_y(_tm);

    var _rects = [];

    for (var gx = 0; gx < _w; gx++) {
        for (var gy = 0; gy < _h; gy++) {
            if (tile_get_index(tilemap_get(_tm, gx, gy)) == 0) continue;

            var _x1 = _ox + gx * _tw;
            var _y1 = _oy + gy * _th;
            var _x2 = _x1 + _tw - 1;
            var _y2 = _y1 + _th - 1;

            var _top = (gy == 0 || tile_get_index(tilemap_get(_tm, gx, gy - 1)) == 0);
            var _bottom = (gy == _h - 1 || tile_get_index(tilemap_get(_tm, gx, gy + 1)) == 0);
            var _left = (gx == 0 || tile_get_index(tilemap_get(_tm, gx - 1, gy)) == 0);
            var _right = (gx == _w - 1 || tile_get_index(tilemap_get(_tm, gx + 1, gy)) == 0);

            // Straight edges (extend _out pixels outside and _in pixels inside)
            if (_top) array_push(_rects, new WallEdge(_x1, _y1 - _out, _x2, _y1 + _in - 1));
            if (_bottom) array_push(_rects, new WallEdge(_x1, _y2 - _in + 1, _x2, _y2 + _out));
            if (_left) array_push(_rects, new WallEdge(_x1 - _out, _y1, _x1 + _in - 1, _y2));
            if (_right) array_push(_rects, new WallEdge(_x2 - _in + 1, _y1, _x2 + _out, _y2));

            // Outer corners
            if (_out > 0) {
                if (_top && _left) array_push(_rects, new WallEdge(_x1 - _out, _y1 - _out, _x1 - 1, _y1 - 1));
                if (_top && _right) array_push(_rects, new WallEdge(_x2 + 1, _y1 - _out, _x2 + _out, _y1 - 1));
                if (_bottom && _left) array_push(_rects, new WallEdge(_x1 - _out, _y2 + 1, _x1 - 1, _y2 + _out));
                if (_bottom && _right) array_push(_rects, new WallEdge(_x2 + 1, _y2 + 1, _x2 + _out, _y2 + _out));
            }
        }
    }

    return _rects;
}

function draw_wall_borders(_rects, _color) {
    var _len = array_length(_rects);
    for (var i = 0; i < _len; i++) {
        var _r = _rects[i];
        draw_edge(_r);
    }
}

function build() {
    outer_border = build_wall_borders("Tiles_Wall", 5, 0);
    inner_border = build_wall_borders("Tiles_Wall", 4, 4);
}
