var _jitter = triggered ? 1 : 0;

for (var i = 0; i < array_length(bugs); i++) {
    var _b = bugs[i];
    var _jx = random_range(-_jitter, _jitter);
    var _jy = random_range(-_jitter, _jitter);

    draw_sprite_ext(spr_scarab, 0, x + _b.ox + _jx, y + _b.oy + _jy, 1, 1, _b.angle, c_white, 1);
}
