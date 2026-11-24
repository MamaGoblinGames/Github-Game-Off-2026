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