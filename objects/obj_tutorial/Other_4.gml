if global.level == 0 {
    next_tutorial_step();
}
else {
    global.controls_text.reset();
    global.controls_status.setAll(true);
    layer_set_visible("TutorialUILayer", false);
    layer_set_visible("ControlsUILayer", true);
    layer_set_visible("TitleScreen", false);
    global.tutorial_info.hide_hover_text = false;
}