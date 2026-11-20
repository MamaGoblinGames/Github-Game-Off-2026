// Inherit the parent event
event_inherited();

// 2. Draw a second copy offset by X and Y
var _offset_x = 0;
var _offset_y = - 12;
//draw_sprite(sprite_index, image_index, x + _offset_x, y + _offset_y);

// Example: Draw a semi-transparent black drop shadow offset by (4, 6)
draw_sprite_ext(
    sprite_index,
    image_index,
    x + _offset_x,
    y + _offset_y,
    image_xscale,
    image_yscale,
    image_angle,
    c_black,
    0.5
);