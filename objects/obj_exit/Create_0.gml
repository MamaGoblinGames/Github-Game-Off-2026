// Inherit the parent event
event_inherited();

_interact_text = "descend";
function canInspect()  {
    return false;
}

function interact() {
    //audio_stop_all();
    obj_game.increaseLevel();
    room_restart();
}
if (instance_exists(obj_player)) {
    depth = obj_player.depth + 10;
}