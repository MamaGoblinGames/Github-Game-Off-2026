if (is_highlighted) {
    if (_highlight_style == "box") {
        draw_set_color(c_white);

        // 1. Draw the 1-pixel outer border (outline = true)
        draw_rectangle(bbox_left-1, bbox_top-1, bbox_right, bbox_bottom, true);
    
        // add a subtle transparent layer inside the box
        draw_set_alpha(0.1);
        draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    
        // Reset draw settings so other objects aren't affected
        draw_set_alpha(1.0);
        draw_set_color(c_white);
    }
    else {
        // draw a 1 pixel white outline using fog
        gpu_set_fog(true, c_white, 0, 1);
        draw_sprite_ext(sprite_index, image_index, x - 1, y, image_xscale, image_yscale, image_angle, c_white, 1);
        draw_sprite_ext(sprite_index, image_index, x + 1, y, image_xscale, image_yscale, image_angle, c_white, 1);
        draw_sprite_ext(sprite_index, image_index, x, y - 1, image_xscale, image_yscale, image_angle, c_white, 1);
        draw_sprite_ext(sprite_index, image_index, x, y + 1, image_xscale, image_yscale, image_angle, c_white, 1);
        gpu_set_fog(false, c_white, 0, 0);
    }
}

// always draw the normal sprite on top
if (_isShown)
    draw_self();
