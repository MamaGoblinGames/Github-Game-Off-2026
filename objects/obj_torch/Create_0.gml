// Inherit the parent event
event_inherited();

offset = image_xscale

_interact_text = "light";
_inspect_text = "put out";

//declare particles
flame = part_system_create(par_flame_torch);
sparks = part_system_create(par_flame_torch_relight);
particles = [flame, sparks]

// Occasionally deletes itself to decrease torch presence
if random(1.0) < global.torch_delete_chance {
    if debug_mode show_debug_message("Removing torch")
    tilemap_set(layer_tilemap_get_id("Tiles_Interact"), 0, x, y)
    instance_destroy()
}

light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light);
light.base_radius = 96;
light.radius = 0;
light.do_burnout = true;
light.burnout_rate_rate = 0.0002;
light.image_blend = make_colour_rgb(255, 201, 133);
relighting = false;

function canInteract() {
    if !instance_exists(obj_item_torch) return false
    return obj_item_torch.light.radius > 0 && light.radius <= light.base_radius;
}
function interact(){
    if (!paused){
        if (obj_item_torch.light.radius > 0 && light.radius < light.base_radius)
        {
            if (!relighting && light.radius < light.base_radius/2)
            {
                audio_play_sound(snd_torch_ignite, 1, false, 0.25*global.volume, 0.5, 1.4); 
                relighting = true;
            }
            
            part_system_position(sparks, x + offset, y+3);
        }
        else relighting = false;
    }
}

function canInspect() {
    return light.radius > 0;
}
function inspect() {
    if (!paused){
        light.radius = 0;
    }
}
