if not paused {
    var lit = get_point_light_level(bbox_right, bbox_bottom) > 0 or
        get_point_light_level(bbox_right, bbox_top) > 0 or
        get_point_light_level(bbox_left, bbox_bottom) > 0 or
        get_point_light_level(bbox_left, bbox_top) > 0 or
        get_point_light_level(x, y) > 0
    var dist = point_distance(x, y, obj_player.x, obj_player.y)
    var far_away = dist > far_range
    var close = dist < 30
    
    // Update state
    switch state {
        case "waiting":
            // Slowly gain anger while lit near the player
            if lit and not far_away {
                anger++
                if anger > stalk_anger {
                    state = "stalking"
                }
            }
            break
        case "stalking":
            // Slowly build anger while following the player from a distance
            if not lit or far_away {
                anger++
                if anger > chase_anger {
                    state = "chasing"
                    audio_play_sound_on(emitter, snd_skitter_away, false, 6, 2.0 * global.volume, 0, 3.0) 
                    //TODO replace with scary sound of choice
                }
            }
            break
        case "chasing":
            // Attack until the player successfully escapes
            if not lit or far_away {
                anger -= 3
                if anger <= 0 {
                    state = "waiting"
                    // Warp to new spot
                    var warp_attempts = 0
                    while warp_attempts < 50 {
                        
                        // Check for walls around destination location
                        var new_x = irandom_range(33, room_width - 34)
                        var new_y = irandom_range(33, room_height - 34)
                        var tiles_clear = true
                        for (var _x = -1; _x < 1; _x++) {
                            for (var _y = -1; _y < 1; _y++) {
                                if not tile_get_empty(tilemap_get_at_pixel(layer_tilemap_get_id("Tiles_Wall"), new_x + 16*_x, new_y + 16*_y)) {
                                    tiles_clear = false
                                    break
                                }
                            }
                            if not tiles_clear break
                        }
                        
                        
                        // Check if player is nearby destination location
                        if tiles_clear and point_distance(new_x, new_y, obj_player.x, obj_player.y) > far_range {
                            path_end()
                            x = new_x
                            y = new_y
                            break
                        }
                        warp_attempts++
                    }
                }
            }
            break
    }
    
    // Act on state
    if not lit or far_away {
        switch state {
            case "stalking":{
                // Follow the player from a distance
                if update_frame >= 5 {
                    mp_grid_path(global.pathfinding_grid, path, x, y, obj_player.x, obj_player.y, false)
                    path_start(path, chase_speed/10, path_action_stop, true)
                    update_frame = 0
                }
                else update_frame++
                if random(1.0) < 0.02 {
                    audio_emitter_position(emitter, x, y, 0)
                    _playing_sound = audio_play_sound_on(emitter, _moving_sound, false, 100, 0.5 * global.volume, random_range(1.0, 1.2), 1.0)
                }
                break
            }
            case "chasing":{
                // Chase the player down as close as possible
                mp_grid_path(global.pathfinding_grid, path, x, y, obj_player.x, obj_player.y, false)
                path_start(path, chase_speed, path_action_stop, true)
                if random(1.0) < 0.04 {
                    audio_emitter_position(emitter, x, y, 0)
                    _playing_sound = audio_play_sound_on(emitter, _moving_sound, false, 100, 0.5 * global.volume, random_range(1.0, 1.2), 1.2)
                }
                break
            }
            case "waiting":
                if _playing_sound != noone {
                    audio_stop_sound(_playing_sound)
                    _playing_sound = noone
                }
                break
        }
    }
    else {
        path_speed = 0
    }
}