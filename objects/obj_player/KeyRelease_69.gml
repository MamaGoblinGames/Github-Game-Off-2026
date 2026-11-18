var _inst = instance_place(x, y, _interactable_objects);
if (_inst != noone) {
    // Check what type of object it is (not needed right now, but will be used for when there are more types of items)
    var _obj_name = object_get_name(_inst.object_index);
    show_debug_message($"Interacted with {_obj_name} (ID: {_inst})");
    switch (_inst.object_index) {
    	case obj_tablet:
            with obj_tablet_zoomed {
                selected_tablet = _inst
                toggleOpen()
            }
            break
        default:
            show_debug_message($"warning: interacted with object {_obj_name} (ID: {_inst}), which has no case statement in object_player")
            break
    }
}
