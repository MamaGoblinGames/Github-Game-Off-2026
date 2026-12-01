// Inherit the parent event
event_inherited();

state = "waiting"
anger = 0
path = path_add()
update_frame = 5
_moving_sound = snd_exit_door_scrape
_playing_sound = noone
emitter = audio_emitter_create()
audio_falloff_set_model(audio_falloff_linear_distance)
audio_emitter_falloff(emitter, 64, 320, 1)
audio_emitter_position(emitter, x, y, 0)

image_index = irandom(sprite_get_number(spr_statue_ruined) - 1)

chase_speed = random_range(4, 6)
far_range = random_range(280, 320)
stalk_anger = random_range(80, 120)
chase_anger = random_range(800, 1200)