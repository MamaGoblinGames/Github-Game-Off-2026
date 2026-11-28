/* -- fade in music --
 * Unfortunately we can't use the built in audio_sound_gain(_music, 1, 10000)
 * in the create, because when you do that on the same frame
 * html5 version doesn't actually fade it in.
 */
if (_music_gain < _target_music_gain && audio_is_playing(_music)) {
    _music_gain = min(_target_music_gain, _music_gain + (delta_time / 1000000) / _music_fade_time_seconds);
    audio_sound_gain(_music, _music_gain, 0);
}

if paused exit;

if (keyboard_check_pressed(ord("M"))) {
    zoomed_out = !zoomed_out;
}

var _target_zoom = zoomed_out ? target_zoom_multiplier : 1;
current_zoom = lerp(current_zoom, _target_zoom, 0.1);

var _new_w = base_w * current_zoom;
var _new_h = base_h * current_zoom;
camera_set_view_size(cam, _new_w, _new_h);

cull_timer++;
if (cull_timer >= cull_interval) {
    cull_timer = 0;

    var _cam = view_camera[0];
    var _vx  = camera_get_view_x(_cam) - cull_padding;
    var _vy  = camera_get_view_y(_cam) - cull_padding;
    var _vw  = camera_get_view_width(_cam) + (cull_padding * 2);
    var _vh  = camera_get_view_height(_cam) + (cull_padding * 2);

    // 1. Deactivate everything except this controller ("true" = notme)
    instance_deactivate_all(true);
    // 2. Reactivate everything inside the padded camera view
    instance_activate_region(_vx, _vy, _vw, _vh, true);
    // 3. Reactivate essential managers/player even if outside the view
    for (var i = 0; i < array_length(cull_always_active); i++) {
        instance_activate_object(cull_always_active[i]);
    }
    
    var _active = instance_count;
    if (_active != cull_last_active) {
        cull_last_active = _active;
        var _culled = max(0, cull_total_instances - _active);
        var _pct    = round((_culled / max(1, cull_total_instances)) * 100);
        show_debug_message($"[CULL] Active: {_active} / {cull_total_instances} | Culled: {_culled} ({_pct}%) | FPS: {fps} (Real: {round(fps_real)})");
    }
}

if (instance_exists(obj_player)) {
    // Find where the camera wants to be based on the player
    var _target_x = obj_player.x - (_new_w * 0.5);
    var _target_y = obj_player.y - (_new_h * 0.5);

    // Clamp it
    var _max_x = max(0, room_width - _new_w);
    var _max_y = max(0, room_height - _new_h);
    _target_x = clamp(_target_x, 0, _max_x);
    _target_y = clamp(_target_y, 0, _max_y);

    // If the view is wider/taller than the room, offset evenly to center the room
    if (_new_w > room_width)  _target_x = (room_width - _new_w) * 0.5;
    if (_new_h > room_height) _target_y = (room_height - _new_h) * 0.5;

    // Smoothly interpolate the camera
    var _cur_x = camera_get_view_x(cam);
    var _cur_y = camera_get_view_y(cam);
    camera_set_view_pos(cam, lerp(_cur_x, _target_x, 0.25), lerp(_cur_y, _target_y, 0.25));
}