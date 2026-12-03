if (global.controls_status.hints) {
    //url_open_ext("https://mama-goblin-games.itch.io/crypt-of-the-old-gods", "_blank");
    if (!hints_ui.is_shown) {
        pause_all();
        hints_ui.show();
    }
}