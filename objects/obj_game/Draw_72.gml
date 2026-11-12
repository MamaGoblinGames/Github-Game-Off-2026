if (global.light_redraw) {
    surface_set_target(global.lighting_surface)
    draw_clear_alpha(0, 0)
    surface_reset_target()
}