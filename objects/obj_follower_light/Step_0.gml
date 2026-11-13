if follow_speed <= 0 {
    x = follow_target.x
    y = follow_target.y
    light.x = x
    light.y = y
}
else {
    var to_x = follow_target.x - x
    var to_y = follow_target.y - y
    var dist = distance_to_object(follow_target)
    if to_x > 0
        x = max(x + to_x / dist * follow_speed, follow_target.x)
    else
        x = min(x + to_x / dist * follow_speed, follow_target.x)
    if to_y > 0
        y = max(y + to_y / dist * follow_speed, follow_target.y)
    else
        y = min(y + to_y / dist * follow_speed, follow_target.y)
}