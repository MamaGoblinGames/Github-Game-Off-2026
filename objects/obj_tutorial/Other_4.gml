if global.level == 0 {
    global.tutorials_text.set(tutorial_steps[0].message);
    global.controls_status.setAll(false);
    global.controls_status.move = true;
}
else {
    global.controls_text.reset();
    global.controls_status.setAll(true);
    layer_set_visible("TutorialUILayer", false);
    layer_set_visible("ControlsUILayer", true);
    global.tutorial_info.hide_hover_text = false;
}