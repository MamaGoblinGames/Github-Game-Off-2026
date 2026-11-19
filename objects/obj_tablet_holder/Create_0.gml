// Inherit the parent event
event_inherited();

_highlight_style = "box";
_tablet = noone;
solved = false;
image_index = irandom(sprite_get_number(spr_glyph)-1)
isShown = false;

//ambient_light = instance_create_layer(x, y, "Instances_Lighting", obj_point_light, {
    //radius:10, image_blend:make_colour_rgb(102, 102, 102)})

//function interact(tablet) {
    //if (_tablet == noone && tablet && tablet != noone) {
        //_tablet = tablet;
        //tablet.x = x;
        //tablet.y = y;
    //}
//}

function interact() {
    if (_tablet == noone) {
        _place();
    }
    else {
        _take();
    }
}


function _place() {
    if _tablet != noone {
        return false;
    }
    
    var tablet = noone;
    with (obj_player) {
        tablet = removeFirstTabletFromInventory();
    }
    if (tablet != noone) {
        tablet.x = x;
        tablet.y = y;
        //tablet.depth = depth + 1;
        tablet.place();
        
        var _sand = part_system_create(par_sand_small); 
        part_system_position(_sand, x, y);
        part_system_layer(_sand,"Assets_Lit")
        
        if (tablet.image_index == self.image_index) {
            solved = true;
            show_debug_message("MATCH!");
            //self.image_blend = make_colour_rgb(117, 255, 255);
            isShown = true;
            //ambient_light.image_blend = make_colour_rgb(20, 102, 102);
        }
        
        
        _tablet = tablet;
        return true;
    }
    return false;
}
function _take() {
    if (_tablet == noone || solved == true) {
        return false;
    }
    with (obj_player) {
        if(addTabletToInventory(other._tablet)) {
            other._tablet = noone;
            return true;
        }
    }
    return false;
}

function isEmpty() {
    return _tablet == noone;
}
