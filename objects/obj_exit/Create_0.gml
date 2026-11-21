// Inherit the parent event
event_inherited();

function interact() {
    audio_stop_all();
    room_goto_next();
}

depth = obj_player.depth + 10;