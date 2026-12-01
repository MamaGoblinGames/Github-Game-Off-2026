if not paused {
    var lit = get_point_light_level(bbox_right, bbox_bottom) > 0 or
        get_point_light_level(bbox_right, bbox_top) > 0 or
        get_point_light_level(bbox_left, bbox_bottom) > 0 or
        get_point_light_level(bbox_left, bbox_top) > 0 or
        get_point_light_level(x, y) > 0
    var dist = point_distance(x, y, obj_player.x, obj_player.y)
    var far_away = dist > 300
    var close = dist < 30
    
    // Update state
    switch state {
        case "waiting":
            // Slowly gain anger while lit near the player
            if lit and not far_away {
                anger++
                if anger > 100 {
                    state = "stalking"
                }
            }
            break
        case "stalking":
            // Slowly build anger while following the player from a distance
            if not lit or far_away {
                anger++
                if anger > 1000 {
                    state = "chasing"
                    audio_play_sound_on(emitter, snd_skitter_away, false, 6, 2.0 * global.volume, 0, 3.0) 
                    //TODO replace with scary sound of choice
                }
            }
            break
        case "chasing":
            // Attack until the player successfully escapes
            if not lit or far_away {
                anger--
                if anger <= 0 {
                    state = "waiting"
                }
            }
            break
    }
    
    show_debug_message(anger)
    
    // Act on state
    if not lit or far_away {
        switch state {
            case "stalking":{
                // Follow the player from a distance
                if update_frame >= 5 {
                    mp_grid_path(global.pathfinding_grid, path, x, y, obj_player.x, obj_player.y, false)
                    path_start(path, 0.5, path_action_stop, true)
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
                path_start(path, 5, path_action_stop, true)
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