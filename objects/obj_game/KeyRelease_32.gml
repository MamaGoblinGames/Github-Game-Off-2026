if (level == 0 && !tutorial_complete && global.tutorial_info.waiting_for_space) {
    global.tutorial_info.space_pressed = true;
}

if (hints_ui.is_shown && !hints_ui.is_revealed) {
    show_debug_message("SPACE hit")
    hints_ui.reveal_hint();
}
