event_inherited();
flame = part_system_create(par_flame_brazier);
particles = [flame]
light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    image_blend: make_colour_rgb(255, 201, 133),
    radius: 160
});