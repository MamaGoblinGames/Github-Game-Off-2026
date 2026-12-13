if (paused) {
    // close the zoomed tablet UI, in case it's open
    obj_tablet_zoomed._close();
    hints_ui.hide();
    // unpause everything
    unpause_all();
}
else if (level > 0) {
    pause_all();
    layer_set_visible("PauseUILayer", true);
}