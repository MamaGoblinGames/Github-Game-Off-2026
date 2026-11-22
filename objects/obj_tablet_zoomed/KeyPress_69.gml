// pick up and put in player inventory, if it can be picked up
if selected_tablet != noone && selected_tablet.canPickup() {
    with(obj_player) {
        addTabletToInventory(other.selected_tablet)
    }
    _close()
}