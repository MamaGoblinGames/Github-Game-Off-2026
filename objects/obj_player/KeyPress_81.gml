if paused exit;

var tablet = removeFirstTabletFromInventory();
if (tablet != noone) {
    tablet.putDown();
}