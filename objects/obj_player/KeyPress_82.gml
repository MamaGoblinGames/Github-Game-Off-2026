if paused || global.pause_player_controls return;

// inspect first item, but only if nothing is currently highlighted
var _noneHighlighted = true;
for (var i = 0; i < array_length(_interactable_objects); i++) {
    with (_interactable_objects[i]) {
        if (is_highlighted) {
            _noneHighlighted = false;
            break;
        }
    }
}
if (_noneHighlighted) {
    inspectFirstTabletInInventory();
}