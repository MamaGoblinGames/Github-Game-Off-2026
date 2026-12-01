var danger_chance = global.level/10 - 0.1

if random(1.0) < danger_chance {
    var bad_statue = instance_create_depth(x, y, layer_get_depth(layer) + 50, obj_enemy_statue, {image_xscale: image_xscale})
    bad_statue.image_index = image_index
    instance_destroy()
}
else {
    depth += 40
}