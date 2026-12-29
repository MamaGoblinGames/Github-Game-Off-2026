// chance that a statue will transform when a tablet is picked up
_danger_chance = 0.5;

// maximum enemies that will be created when a tablet is picked up
_max_enemies = global.level * 2;

depth += 40;

function trigger() {
    var enemy_count = instance_number(obj_enemy_statue);
    var danger_chance = 0.5;
    if enemy_count < _max_enemies && random(1.0) < danger_chance {
        var bad_statue = instance_create_depth(x, y, depth - 1, obj_enemy_statue, {image_xscale: image_xscale})
        bad_statue.image_index = image_index
        instance_destroy()
    }
}
