if (state == "opening") {
    anim_progress = min(anim_progress + anim_speed, 1);
    if (anim_progress >= 1) {
        state = "open";
    }
}
else if (state == "closing") {
    anim_progress = max(anim_progress - anim_speed, 0);
    if (anim_progress <= 0) {
        state = "closed";
        layer_set_visible("TabletUILayer", false); // Hide layer once off-screen
    }
}

var anim_ease = 1 - power(1 - anim_progress, 3);
y_offset = lerp(slide_distance, 0, anim_ease);