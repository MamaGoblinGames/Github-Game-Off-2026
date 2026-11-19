// Inherit the parent event
event_inherited();

//declare particles
flame = part_system_create(par_flame_torch_2);

//part_system_global_space(flame, true)
follow_speed = .25;
vx = 0;
vy = 0;

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light);
light.do_burnout = true;
light.burnout_rate_rate = 0.01;
light.image_blend = make_colour_rgb(255, 201, 133);
relighting = false

//collision
wall_tilemap = layer_tilemap_get_id("Tiles_Wall");