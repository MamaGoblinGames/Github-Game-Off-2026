if state == "opening" {
    anim_progress = min(anim_progress + anim_speed, 1)
    if anim_progress >= 1 {
        state = "open"
        layer_text_text(_text_id, "[e] pick up");
    }
}
else if state == "closing" {
    anim_progress = max(anim_progress - anim_speed, 0)
    if anim_progress <= 0 {
        with obj_game unpause_all()
        state = "closed"
    }
}

var anim_ease = 1 - power(1 - anim_progress, 3)
y_offset = lerp(slide_distance, 0, anim_ease)