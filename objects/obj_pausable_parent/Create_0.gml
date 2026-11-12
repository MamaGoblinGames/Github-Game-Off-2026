function pause() {
    paused = true
    pause_cache = {
        vspeed: vspeed,
        hspeed: hspeed,
        image_speed: image_speed,
        path_speed: path_speed
        // TODO figure out what else to save when pausing
    }
    vspeed = 0
    hspeed = 0
    image_speed = 0
    path_speed = 0
}

function unpause() {
    paused = false
    vspeed = pause_cache.vspeed
    hspeed = pause_cache.hspeed
    image_speed = pause_cache.image_speed
    path_speed = pause_cache.path_speed
}