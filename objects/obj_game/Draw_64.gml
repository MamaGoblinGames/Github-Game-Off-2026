if debug_mode {
    draw_set_color(c_white);
    draw_text(20, 20, "FPS: " + string(fps));
    draw_text(20, 40, "Real FPS: " + string(fps_real));
}