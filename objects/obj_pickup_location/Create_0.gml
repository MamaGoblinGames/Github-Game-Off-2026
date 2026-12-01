function PickUpSpot(_x, _y, _rarity, _chance) constructor {
    x = _x
    y = _y
    rarity = _rarity
    chance = _chance
}

function get_spot() {
    return new PickUpSpot(x, y, rarity, chance)
}
