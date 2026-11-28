if debug_mode {
    avg_fps += fps
    avg_fps_real += fps_real
    fps_frame++
    if fps_frame == fps_display_interval {
        avg_fps_display = avg_fps/fps_display_interval
        avg_fps_real_display = avg_fps_real/fps_display_interval
        avg_fps = 0
        avg_fps_real = 0
        fps_frame = 0
    }
    draw_set_color(c_white)
    draw_text(20, 20, "FPS: " + string(avg_fps_display))
    draw_text(20, 40, "Real FPS: " + string(avg_fps_real_display))
    var timing_method = display_get_timing_method()
    if (timing_method == tm_countvsyncs or timing_method == tm_countvsyncs_winalt)
        draw_text(20, 60, "VSync ON")
    else
        draw_text(20, 60, "VSync OFF")
    draw_text(20, 80, "Shadow Color: " + shadow_color_names[shadow_color_id])
    draw_text(20, 100, "Lighting Frame: " + string(global.lighting_frame))
    draw_text(20, 120, "Lighting Redraw: " + string(global.light_redraw))
    draw_text(20, 140, "Graphics Level: " + global.selected_lighting_graphics_level)
    
    var _active = instance_count;
    var _culled = max(0, cull_total_instances - _active);
    var _pct    = round((_culled / max(1, cull_total_instances)) * 100);
    draw_text(20, 180, $"Active: {_active}/{cull_total_instances} | Culled: {_pct}%");
}