event_inherited();

if not paused {
    part_system_position(flame, x+ offset, y+3);
    
    //scale flame with burnout
    part_system_colour(flame,c_white,light.radius/light.base_radius)
    
    if (light.radius < light.base_radius && relighting)
    {
            light.relight();
    }
    else relighting = false;
}
