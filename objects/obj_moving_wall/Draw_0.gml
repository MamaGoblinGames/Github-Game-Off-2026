draw_self();

draw_set_color(#3A3A3A);
draw_rectangle(bbox_left-edge_size, bbox_top-edge_size, bbox_right+edge_size, bbox_bottom+edge_size, false);
draw_set_color(#878787);
draw_rectangle(bbox_left-inner_size, bbox_top-inner_size, bbox_right+inner_size, bbox_bottom+inner_size, false);
draw_set_color(c_white);
