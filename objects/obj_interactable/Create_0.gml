// Inherit the parent event
event_inherited();

is_highlighted = false;
_highlight_style = "trace";
_isShown = true;

function canInteract() {
    return true;
}
function canInspect() {
    return true;
}
function isSelected() {
    return is_highlighted;
}

function interact() {
    if debug_mode show_debug_message("interacted with object that has no interact() function defined yet");
}

function inspect() {
    if debug_mode show_debug_message("interacted with object that has no inspect() function defined yet");
}