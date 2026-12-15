event_inherited();

is_moving = false;
moved = false;
old_x = x;
old_y = y;
depth = layer_get_depth("Tiles_Wall_Edge") - 2;

inner_size = 4;
edge_size = inner_size + 1;

function draw_wall_border(_r, _color) {
    draw_set_color(_color);
    draw_rectangle(_r[0], _r[1], _r[2], _r[3], false);
    draw_set_color(c_white);
}