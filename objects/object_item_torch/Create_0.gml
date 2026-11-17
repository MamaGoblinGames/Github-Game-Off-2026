// Inherit the parent event
event_inherited();
flame = part_system_create(par_flame_torch_2);
//part_system_global_space(flame, true)
follow_speed = .25;
vx = 0;
vy = 0;

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light);
light.do_burnout = true;
light.burnout_rate_rate = 0.005;