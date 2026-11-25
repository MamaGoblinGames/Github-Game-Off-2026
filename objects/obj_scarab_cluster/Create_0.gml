depth = layer_get_depth("Tiles_Ground") - 1;

light_threshold = 0.05;
scatter_delay = 0.5; // Seconds
triggered = false;
bug_count = 20;
bug_range = 10; // randomly placd at +/- this number of pixels

bugs = [];
repeat (bug_count) {
    array_push(bugs, {
        ox: random_range(-bug_range, bug_range),
        oy: random_range(-bug_range, bug_range),
        angle: random(360)
    });
}

// play skittering sound
idle_skitter_sound = audio_play_sound_at(
    snd_skitter, // Your sound asset
    x, y, 0,            // World position (z = 0 for 2D)
    64,                 // falloff_ref: full volume within 64px
    280,                // falloff_max: completely silent at 320px
    1,                  // falloff_factor: standard 1.0 curve
    true,              // loop
    10,                 // priority
    0.5,                  // gain (optional: volume multiplier)
    0,                  // offset (optional: start time)
    random_range(0.9, 1.1) // pitch (optional: subtle variation)
);