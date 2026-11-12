if not paused {
    x = mouse_x
    y = mouse_y
    if instance_exists(light) {
        light.x = x
        light.y = y
    }
}