_decodedGlyphIndex = (image_index + obj_cipher_key.image_index+1) % sprite_get_number(spr_glyph);

if(start_solved) {
    _tablet = instance_create_layer(x, y, "Instances_Lit", obj_tablet);
    _tablet.glyph_index = _decodedGlyphIndex;
    _tablet.image_index = _decodedGlyphIndex;
    _tablet._status = "placed";
    _solved = true;
    if (_checkFullSolve()) {
        with (obj_exit_door) {
            open();
        }
    }
}