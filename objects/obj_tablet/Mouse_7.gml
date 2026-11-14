if not paused {
    layer_set_visible("TabletUILayer", true)
    
    with obj_tablet_zoomed {
        if state == "closed" || state == "closing" {
            state = "opening"
            anim_progress = 0
            y_offset = slide_distance
        }
    }
}
