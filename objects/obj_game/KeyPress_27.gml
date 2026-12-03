if (paused) {
    // close the zoomed tablet UI, in case it's open
    obj_tablet_zoomed._close();
    hints_ui.hide();
    // unpause everything
    unpause_all();
    
    if (level == 0 && !tutorial_complete && global.tutorial_info.waiting_for_esc) {
        global.tutorial_info.esc_pressed = true;
    }
}
else if (level > 0) {
    pause_all();
    layer_set_visible("PauseUILayer", true);
}