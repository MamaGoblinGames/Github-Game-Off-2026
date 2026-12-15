draw_self();

draw_set_color(#3A3A3A);
//draw_rectangle(bbox_left-edge_size, bbox_top-edge_size, bbox_right+edge_size, bbox_bottom+edge_size, false);
//draw_set_color(#878787);
var _x1 = bbox_left - edge_size;
var _y1 = bbox_top - edge_size;
var _x2 = bbox_right  +  edge_size; // +1 because GameMaker bboxes are inclusive
var _y2 = bbox_bottom + edge_size;
draw_set_color(#878787);
//draw_textured_border(_x1, _y1, _x2, _y2, inner_size, spr_wall_edge);
draw_sprite_stretched(spr_wall_edge, -1, _x1, _y1, _x2 - _x1, _y2 - _y1);
//draw_rectangle(bbox_left-inner_size, bbox_top-inner_size, bbox_right+inner_size, bbox_bottom+inner_size, false);
draw_set_color(c_white);
