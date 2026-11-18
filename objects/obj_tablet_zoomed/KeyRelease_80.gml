// pick up and put in player inventory
if selected_tablet && selected_tablet.canPickup() {
    with(obj_player) {
        addTabletToInventory(other.selected_tablet)
    }
    
    // then close the zoomed view
    close()
}