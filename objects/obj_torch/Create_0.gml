// Inherit the parent event
event_inherited();

//declare particles
flame = part_system_create(par_flame_torch);
sparks = part_system_create(par_flame_torch_relight);
particles = [flame, sparks]

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light);
light.base_radius = 96;
light.radius = 0;
light.do_burnout = true;
light.burnout_rate_rate = 0.0002;
light.image_blend = make_colour_rgb(255, 201, 133);
relighting = false
//light.cast_shadows = false;

