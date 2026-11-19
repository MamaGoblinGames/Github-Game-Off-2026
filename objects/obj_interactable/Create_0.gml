// Inherit the parent event
event_inherited();

is_highlighted = false;

function canInteract() {
    return true;
}

function interact() {
    show_debug_message("interacted with object that has no interact() function defined yet");
}