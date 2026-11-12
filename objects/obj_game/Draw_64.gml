if debug_mode {
    draw_set_color(c_white)
    draw_text(20, 20, "FPS: " + string(fps))
    draw_text(20, 40, "Real FPS: " + string(fps_real))
    var timing_method = display_get_timing_method()
    if (timing_method == tm_countvsyncs or timing_method == tm_countvsyncs_winalt)
        draw_text(20, 60, "VSync ON")
    else
        draw_text(20, 60, "VSync OFF")
    draw_text(20, 80, "Shadow Color: " + shadow_color_names[shadow_color_id])
    draw_text(20, 100, "Lighting Frame: " + string(global.lighting_frame))
    draw_text(20, 120, "Lighting Redraw: " + string(global.light_redraw))
}