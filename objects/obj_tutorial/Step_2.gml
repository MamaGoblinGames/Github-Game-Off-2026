if (global.level == 0 && !tutorial_complete) {
    global.tutorial_info.player = obj_player;
    global.tutorial_info.wall_torch = obj_torch;
    global.tutorial_info.player_torch = obj_item_torch;
    global.tutorial_info.exit_door = obj_exit_door;
    global.tutorial_info.initial_pos = global.player_initial_pos;
    //global.tutorial_info.title_screen = title_screen;
    
    if debug_mode show_debug_message($"info={global.tutorial_info}")
    if (current_tutorial_step.checkCompleted(global.tutorial_info)) {
        if (struct_exists(current_tutorial_step, "complete")) {
            current_tutorial_step.complete();
        }
        next_tutorial_step();
    }
}