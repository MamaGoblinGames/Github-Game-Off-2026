if (light.radius < light.base_radius)
{
    sparks = part_system_create(par_flame_torch_relight);
    //part_system_global_space(sparks, true);
    part_system_position(sparks, x, y - 7);
    light.reLight();
}
