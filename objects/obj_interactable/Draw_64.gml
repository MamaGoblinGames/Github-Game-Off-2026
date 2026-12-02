// In the interactable object's Draw GUI event
if (prompt_alpha <= 0 || paused || global.tutorial_info.hide_hover_text) exit;
    
var _controls = [];
if (canInteract()) {
    array_push(_controls, $"[E] {_interact_text}");
}
if (canInspect()) {
    array_push(_controls, $"[R] {_inspect_text}");
}
var _text = string_join_ext(" | ", _controls);
if _text == "" exit;

var _cam = view_camera[0];
var _vx  = camera_get_view_x(_cam);
var _vy  = camera_get_view_y(_cam);
var _vw  = camera_get_view_width(_cam);
var _vh  = camera_get_view_height(_cam);

// Map world position (above the sprite's top edge) to GUI space
var _rise  = (1 - prompt_alpha) * 12;
var _bob   = sin(current_time * 0.0025) * 4;
var _gx    = ((x - _vx) / _vw) * display_get_gui_width();
var _gy    = ((bbox_top - 6 - _vy) / _vh) * display_get_gui_height() + _bob + _rise;

draw_set_font(HoverFont);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_alpha(prompt_alpha);

draw_set_color(c_black);
draw_text(_gx + 2, _gy + 2, _text);

draw_set_color(c_white);
draw_text(_gx, _gy, _text);

// Reset so other GUI elements aren't affected
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);