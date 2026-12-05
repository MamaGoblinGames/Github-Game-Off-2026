function PickUpSpot(_x, _y, _rarity, _chance) constructor {
    x = _x
    y = _y
    rarity = _rarity
    chance = _chance
}

function get_spot() {
    // add offset to center the object in the right spot
    return new PickUpSpot(x+7, y+7, rarity, chance)
}
