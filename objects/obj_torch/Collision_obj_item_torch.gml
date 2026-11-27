if (other.light.radius > 0 and not paused)
{
    if (light.radius < light.base_radius)
    {
        if (!relighting)
        {
            audio_play_sound(snd_torch_ignite, 1, false, 0.25, 0.5, 1.4);
            relighting = true;
        }
        
        light.reLight();
        part_system_position(sparks, x + offset, y+3);
    }
    else
    {
        light.radius = light.base_radius + 5;
        relighting = false;
    }
}

