var lit = get_point_light_level(bbox_right, bbox_bottom) > 0 or
        get_point_light_level(bbox_right, bbox_top) > 0 or
        get_point_light_level(bbox_left, bbox_bottom) > 0 or
        get_point_light_level(bbox_left, bbox_top) > 0 or
        get_point_light_level(x, y) > 0
if not lit and global.bug_anger < 80 {
    global.bug_anger += 0.2
}