// Inherit the parent event
event_inherited();

// draw the glyph in front of this holder so the player knows what to place
draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y + 18,
    image_xscale,
    image_yscale,
    image_angle,
    // semi-transparent black
    c_black,
    0.25
);

if (_solved && _decodedGlyphIndex >= 0) {
    draw_sprite_ext(
        sprite_index,
        _decodedGlyphIndex,
        x,
        y,
        image_xscale,
        image_yscale,
        image_angle,
        c_white,
        1
    );
}