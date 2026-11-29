if not is_open and not paused {
    is_open = true
    obj_game.pause_all();
    global.controls_text.set("[a] rotate left  |  [d] rotate right  |  [esc] close");
    audio_stop_sound(snd_cipher_close);
    audio_play_sound(snd_cipher_open, 1, false, random_range(0.9, 1), random_range(0, 0.1), random_range(0.95, 1.05));
}