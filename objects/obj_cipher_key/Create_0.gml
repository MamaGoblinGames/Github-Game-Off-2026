// Inherit the parent event
event_inherited();

_zoomed_sprite = spr_cipher_key_zoomed;
if (glyph_index == -1) {
    glyph_index = irandom(sprite_get_number(spr_cipher_key)-1);
}
image_index = glyph_index;
type = "key";
placed = false;