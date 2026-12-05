// Clear out old decor
var tilemap = layer_tilemap_get_id("Tiles_Deco")
var wall_tilemap = layer_tilemap_get_id("Tiles_Wall")
var tile_x = tilemap_get_cell_x_at_pixel(tilemap, x, y)
var tile_y = tilemap_get_cell_y_at_pixel(tilemap, x, y)
if start_cleared
    for (var _x = 0; _x < 16; _x++)
        for (var _y = 0; _y < 16; _y++)
            tilemap_set(tilemap, 0, tile_x + _x, tile_y + _y)

// Deck of possible positions
var total_cells = 16 * 16
var unmapped = array_create(total_cells)
for (var i = 0; i < total_cells; i++) unmapped[i] = i
unmapped = array_shuffle(unmapped)

// Add new decor
if not is_array(tile_options) {
    while decor_to_place > 0 and array_length(unmapped) > 0 {
        var spot = array_pop(unmapped)
        var _x = spot mod 16 + tile_x
        var _y = spot div 16 + tile_y
        
        if (avoid_walls and tilemap_get(wall_tilemap, _x, _y) > 0) or
           (avoid_other_decor and tilemap_get(tilemap, _x, _y) > 0) {
            continue
        }
        
        decor_to_place--
        tilemap_set(tilemap, irandom(tile_options - 1) + 1, _x, _y)
    }
}
else {
    var option_count = array_length(tile_options)
    while decor_to_place > 0 and array_length(unmapped) > 0 {
        var spot = array_pop(unmapped)
        var _x = spot mod 16 + tile_x
        var _y = spot div 16 + tile_y
        
        if (avoid_walls and tilemap_get(wall_tilemap, _x, _y) > 0) or
           (avoid_other_decor and tilemap_get(tilemap, _x, _y)) {
            continue
        }
        
        decor_to_place--
        tilemap_set(tilemap, tile_options[irandom(option_count - 1)], _x, _y)
    }
}

//spawn ambient objects
if (irandom(2) == 0){
    repeat (20) {
        var scarab_x = x + irandom(255);
        var scarab_y = y + irandom(255);
        var cell_x = tilemap_get_cell_x_at_pixel(wall_tilemap, scarab_x, scarab_y);
        var cell_y = tilemap_get_cell_y_at_pixel(wall_tilemap, scarab_x, scarab_y);
        
        if (tilemap_get(wall_tilemap, cell_x, cell_y) <= 0) {
            instance_create_layer(scarab_x, scarab_y, "Instances_Lit", obj_scarab_cluster);
            break;
        }
    }
}




instance_destroy()
