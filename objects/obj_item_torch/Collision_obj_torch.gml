if (other.light.radius > 0)
{
    if (light.radius < light.base_radius - 5)
    {
        if (!relighting)
        {
            audio_play_sound(snd_torch_ignite, 1, false, .3 * global.volume, 0.5, 1.4);
            relighting = true;
            
            var _sparks = part_system_create(par_flame_torch_relight);
            part_system_position(_sparks, x, y-7);
        }
    }
    else relighting = false;
    
    light.relight();
}