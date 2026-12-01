if paused && !global.pause_player_controls exit;

var tablet = removeFirstTabletFromInventory();
if (tablet != noone) {
    tablet.putDown();
}