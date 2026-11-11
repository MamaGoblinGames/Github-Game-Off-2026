var cam = view_camera[0]
var cam_dx = keyboard_check(ord("D")) - keyboard_check(ord("A"))
var cam_dy = keyboard_check(ord("S")) - keyboard_check(ord("W"))
var cam_x = camera_get_view_x(cam) + cam_dx
var cam_y = camera_get_view_y(cam) + cam_dy
cam_x = clamp(cam_x, 0, room_width - camera_get_view_width(cam))
cam_y = clamp(cam_y, 0, room_width - camera_get_view_height(cam))

show_debug_message(string_concat("Camera position: ", cam_x, cam_y))

camera_set_view_pos(cam, cam_x, cam_y)