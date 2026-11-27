// if inspecting a tablet from inventory, drop it and close the zoomed view
if selected_tablet != noone && selected_tablet.isPickedUp() {
    var tablet = obj_player.removeFirstTabletFromInventory();
    tablet.putDown();
    _close();
}