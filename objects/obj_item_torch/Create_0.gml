// Inherit the parent event
event_inherited();

//declare particles
flame = part_system_create(par_flame_torch_2);

//part_system_global_space(flame, true)
vx = 0;
vy = 0;
h_offset = 10;
v_offset = 1;

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    do_burnout: true,
    burnout_rate_rate: 0.005,
    image_blend: make_colour_rgb(255, 201, 133)
});
relighting = false

//collision
wall_tilemap = layer_tilemap_get_id("Tiles_Wall");
_colliders = tag_get_asset_ids("solid", asset_object);
array_push(_colliders, wall_tilemap);