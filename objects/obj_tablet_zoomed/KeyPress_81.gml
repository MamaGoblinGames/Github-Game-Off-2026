// if inspecting a tablet from inventory, drop it and close the zoomed view
if selected_tablet != noone && selected_tablet.isPickedUp() {
    obj_player.removeFirstTabletFromInventory();
    _close();
}