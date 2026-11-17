var interactable_objects = tag_get_asset_ids("interactable", asset_object);

var _inst = instance_place(x, y, interactable_objects);
if (_inst != noone) {
    // Check what type of object it is (not needed right now, but will be used for when there are more types of items)
    switch (_inst.object_index) {
    	case obj_tablet:
            with obj_tablet_zoomed {
                toggleOpen()
            }
            break
        default:
            break
    }
}
