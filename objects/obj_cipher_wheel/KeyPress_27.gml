if is_open {
    is_open = false
    global.controls_text.reset();
    audio_stop_sound(snd_cipher_close);
    audio_play_sound(snd_cipher_open, 1, false, random_range(0.9, 1), random_range(0, 0.1), random_range(0.95, 1.05));
}