if (paused) {
    // close the zoomed tablet UI, in case it's open
    obj_tablet_zoomed._close();
    // unpause everything
    unpause_all();
}
else pause_all()