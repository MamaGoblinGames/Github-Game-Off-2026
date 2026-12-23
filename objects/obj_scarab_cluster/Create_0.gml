depth = layer_get_depth("Tiles_Ground") - 1;

light_threshold = 0.05;
scatter_delay = 0.5; // Seconds
triggered = false;
bug_count = 20;
bug_range = 10; // randomly placd at +/- this number of pixels
scattered = false;
flee_dir  = 0;
flee_spd  = 2.25; // the average bug particle speed (1.5 to 3.0)

bugs = [];
repeat (bug_count) {
    array_push(bugs, {
        ox: random_range(-bug_range, bug_range),
        oy: random_range(-bug_range, bug_range),
        angle: random(360)
    });
}

emitter = audio_emitter_create();
audio_falloff_set_model(audio_falloff_linear_distance)
audio_emitter_falloff(emitter, 64, 240, 1);
audio_emitter_position(emitter, x, y, 0);
idle_snd = audio_play_sound_on(emitter, snd_skitter, true, 4, 0.5 *global.volume, 0, random_range(0.9, 1.1));
scatter_snd = -1;
affecting_light = noone;