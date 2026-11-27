if (other.light.radius > 0 and not paused)
{
    if (light.radius < light.base_radius - 5)
    {
        if (!relighting and other.light.radius >= other.light.base_radius - 5)
        {
            audio_play_sound(snd_torch_ignite, 1, false, 0.25*global.volume, 0.5, 1.4); 
            relighting = true;
        }
        
        part_system_position(sparks, x + offset, y+3);
    }
    else relighting = false;
    
    light.relight();
}

