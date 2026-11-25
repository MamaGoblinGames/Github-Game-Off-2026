// Bitmask because Reddit says so
#macro NORTH 1
#macro EAST 2
#macro SOUTH 4
#macro WEST 8
#macro VISITED 16
#macro BLOCKED 32
dir_lookup = [NORTH, EAST, SOUTH, WEST]
dir_reverse = [SOUTH, WEST, NORTH, EAST]
dir_delookup = [undefined, 0, 1, undefined, 2, undefined, undefined, undefined, 3]
dx = [0, 1, 0, -1]
dy = [-1, 0, 1, 0]

// Generate a maze as a ds_grid of values representing the open directions
// TODO add allowing a provided set of already set tiles
// The plan:
// - set predefined tiles up as normal
// - set tiles attached to predefined tiles as VISITED with a direction defined into the prexising tile
// - also track a set of tiles to be updated, maybe
function generate(_w, _h, _pregen = undefined) {
    
    // Keep track of the maze and path
    // TODO remember to deallocate the returned grid when done
    var maze = ds_grid_create(_w, _h)
    var path = ds_grid_create(_w, _h)
    ds_grid_clear(maze, 0)
    ds_grid_clear(path, -1)
    
    // Deck of random starting spots
    var total_cells = _w * _h
    var unmapped = array_create(total_cells)
    for (var i = 0; i < total_cells; i++) unmapped[i] = i
    unmapped = array_shuffle(unmapped)
    
    // Set up pregenerated sections correctly
    if not is_undefined(_pregen) {
        ds_grid_copy(maze, _pregen)
        for (var _x = 0; _x < _w; _x++) {
            for (var _y = 0; _y < _h; _y++) {
                var tile = _pregen[# _x, _y]
                if tile != 0 {
                    if tile & NORTH and _y >= 1 and _pregen[# _x, _y - 1] == 0 maze[# _x, _y - 1] |= SOUTH
                    if tile & EAST and _x < _w - 1 and _pregen[# _x + 1, _y] == 0 maze[# _x + 1, _y] |= WEST
                    if tile & SOUTH and _y < _h - 1 and _pregen[# _x, _y + 1] == 0 maze[# _x, _y + 1] |= NORTH
                    if tile & WEST and _x >= 1 and _pregen[# _x - 1, _y] == 0 maze[# _x - 1, _y] |= EAST
                    maze[# _x, _y] |= VISITED | BLOCKED
                }
            }
        }
    }
    else {
        // First maze bit
        var start_spot = array_pop(unmapped)
        maze[# start_spot mod _w, start_spot div _w] = VISITED
    }
    
    // Random walk go
    while (array_length(unmapped) > 0) {
        var spot = array_pop(unmapped)
        var path_x = spot mod _w
        var path_y = spot div _w
        
        if maze[# path_x, path_y] != 0 continue // Skip already visited tiles
        
        var start_x = path_x
        var start_y = path_y
        
        // Release the probe
        while maze[# path_x, path_y] == 0 {
            var dir = irandom(3)
            var next_x = path_x + dx[dir]
            var next_y = path_y + dy[dir]
            
            if next_x >= 0 and next_x < _w and next_y >= 0 and next_y < _h
                and not (maze[# next_x, next_y] & BLOCKED) {
                // Now actually move
                path[# path_x, path_y] = dir;
                path_x = next_x
                path_y = next_y
            }
        }
        
        // Plot the new maze bit
        path_x = start_x;
        path_y = start_y;
        var done = false
        while !done {
            var dir = path[# path_x, path_y]
            var next_x = path_x + dx[dir]
            var next_y = path_y + dy[dir]
            
            done = maze[# next_x, next_y] != 0
            
            // Additive connection bits :P
            maze[# path_x, path_y] |= dir_lookup[dir] | VISITED
            maze[# next_x, next_y] |= dir_reverse[dir] | VISITED
            
            path_x = next_x
            path_y = next_y
        }
    }
    
    // Remove the remaining visit flags
    for (var _x = 0; _x < _w; _x++)
        for (var _y = 0; _y < _h; _y++)
            maze[# _x, _y] &= ~(VISITED | BLOCKED)
    
    ds_grid_destroy(path)
    return maze
}

/* 
Node struct format:
Node {
    map_to:{
        x:int,
        y:int,
    },
    doors:[Node, Node, Node]
*/

function to_nodes(_pregen) {
    
    var _w = ds_grid_width(_pregen)
    var _h = ds_grid_height(_pregen)
    var _cells = _w * _h
    
    //TODO finish this
}

function generate_from_nodes(_nodes) {
    //TODO finish this
}

// Only for testing purposes
function put_maze_to_tiles(maze, tilemap) {
    for (var _x = 0; _x < ds_grid_width(maze); _x++) {
        for (var _y = 0; _y < ds_grid_height(maze); _y++) {
            tilemap_set(tilemap, maze[# _x, _y]+1, _x, _y)
        }
    }
}

// Test case
randomise()
var start_time = get_timer()
var test_pregen = ds_grid_create(maze_width, maze_height)
ds_grid_clear(test_pregen, 0)
test_pregen[# 0, 0] = EAST | SOUTH
test_pregen[# 0, 1] = EAST | SOUTH | NORTH
test_pregen[# 1, 0] = EAST | SOUTH | WEST
test_pregen[# 1, 1] = EAST | SOUTH | WEST | NORTH
test_pregen[# 3, 4] = EAST
var new_maze = generate(maze_width, maze_height, test_pregen)
put_maze_to_tiles(new_maze, layer_tilemap_get_id("Tiles_Maze"))
ds_grid_destroy(new_maze)
ds_grid_destroy(test_pregen)
var end_time = get_timer()
show_debug_message(end_time - start_time)
// * */

// Old version (bad)
/*
var unmapped_cells = {}
for (var _x = 0; _x < maze_width; _x++) {
    for (var _y = 0; _y < maze_height; _y++) {
        unmapped_cells[$string(_x, ",", _y)] = true;
    }
}
var connections_remaining = maze_width * maze_height - 1
var connections = []

// Seed cell
struct_remove(unmapped_cells, string(irandom_range(0, maze_width-1), ",", irandom_range(0, maze_height-1)))

// Random walk go
do {
    
    // Current random walk
    var current_x = 
    var current_y = irandom_range(0, maze_height-1)
    var path_x = [current_x]
    var path_y = [current_y]
    
    while true {
        
        // Pick a direction and check if it's already in the maze
        var dir = irandom_range(0, 3) // +x, -x, +y, -y
        var next_x = current_x;
        var next_y = current_y;
        
        switch dir {
            case 0:
                next_x++
                break
            case 1:
                next_x--
                break
            case 2:
                next_y++
                break
            case 3:
                next_y--
                break
        }
        
        if struct_exists(unmapped_cells(next_));
    }
    
} until connections_remaining == 0
 * */
