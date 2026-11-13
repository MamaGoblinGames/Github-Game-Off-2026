draw_sprite_ext(
    sprite_index, 
    image_index, 
    x, 
    y + y_offset, // Slides tablet up into place
    image_xscale, 
    image_yscale, 
    image_angle, 
    image_blend, 
    anim_progress // Fades alpha from 0 to 1 as it rises
);