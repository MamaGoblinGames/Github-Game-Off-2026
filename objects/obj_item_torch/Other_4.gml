//declare particles
flame = part_system_create(par_flame_torch_2);
particles = [flame]

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    do_burnout: true,
    burnout_rate_rate: 0.005,
    image_blend: make_colour_rgb(255, 201, 133)
});
if (global.level == 0) {
    light.radius = 0;
}
relighting = false