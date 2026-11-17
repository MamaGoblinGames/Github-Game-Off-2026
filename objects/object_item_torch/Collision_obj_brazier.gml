if (light.radius < light.base_radius)
{
    if (!relighting)
    {
        audio_play_sound(snd_torch_ignite, 1, false, .4, 0, 1.4);
        relighting = true;
    }
    
    light.reLight();
    part_system_position(sparks, x, y - 7);
}
else
{
    light.radius = light.base_radius + 5;
    relighting = false;
}
