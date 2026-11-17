var _inst = instance_place(x, y, [obj_tablet]);
if (_inst != noone) {
    // Check what type of object it is (not needed right now, but will be used for when there are more types of items)
    if (_inst.object_index == obj_tablet) {
        show_debug_message("open!")
        with obj_tablet_zoomed {
            show_debug_message("really open")
            toggleOpen()
        }
    }
}
