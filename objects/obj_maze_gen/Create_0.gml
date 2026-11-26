// Bitmask because Reddit says so
#macro NORTH 1
#macro EAST 2
#macro SOUTH 4
#macro WEST 8
#macro VISITED 16
#macro FIXED 16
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

function MazeNode(_cell) constructor {
    cell = _cell
    doors = []
    in_maze = false
    walk_next = undefined
}

function MazeDoor(_target, _cell, _dir) constructor {
    target = _target
    cell = _cell
    dir = _dir
}

function to_graph(_maze) {
    
    var _w = ds_grid_width(_maze)
    var _h = ds_grid_height(_maze)
    var _cells = _w * _h
    
    // Find fixed sections and add stubs
    for (var _x = 0; _x < _w; _x++) {
        for (var _y = 0; _y < _h; _y++) {
            var val = _maze[# _x, _y]
            if val != 0 {
                _maze[# _x, _y] |= FIXED
            }
        }
    }
    
    // Stubs
    for (var _x = 0; _x < _w; _x++) {
        for (var _y = 0; _y < _h; _y++) {
            var val = _maze[# _x, _y]
            if not (val & FIXED) continue
            for (var dir = 0; dir < 4; dir++) {
                if not (val & dir_lookup[dir]) continue
                var stub_x = _x + dx[dir]
                var stub_y = _y + dy[dir]
                if _maze[# stub_x, stub_y] & FIXED continue
                _maze[# stub_x, stub_y] |= dir_reverse[dir]
            }
        }
    }
    
    // Turn everything into nodes
    var nodes = []
    var cell_to_node = array_create(_cells, -1)
    for (var i = 0; i < _cells; i++) {
        if cell_to_node[i] != -1 continue
        var _x = i mod _w
        var _y = i div _w
        
        // Make node if not already assigned and free
        if _maze[# _x, _y] == 0 {
            cell_to_node[i] = array_length(nodes)
            array_push(nodes, new MazeNode(i))
            continue
        }
        
        // Fixed sections and stubs
        var supernode_id = array_length(nodes)
        var members = [i]
        var has_stub = false
        cell_to_node[i] = supernode_id
        
        // Flood fill loop, only ends when a new member doesn't get added at the end
        for (var j = 0; j < array_length(members); j++) {
            var member = members[j]
            var member_x = member mod _w
            var member_y = member div _w
            var member_val = _maze[# member_x, member_y]
            if not (member_val & FIXED) has_stub = true
            for (var dir = 0; dir < 4; dir++) {
                if not (member_val & dir_lookup[dir]) continue
                var next = (member_x + dx[dir]) + (member_y + dy[dir]) * _w
                if cell_to_node[next] != -1 continue
                cell_to_node[next] = supernode_id
                array_push(members, next)
            }
        }
        
        if has_stub { // Connected to maze
            array_push(nodes, new MazeNode(i))
        }
        else { // Completely sealed off, like complete maze, exclude
            for (var j = 0; j < array_length(members); j++) cell_to_node[members[j]] = -2
        }
    }
    
    // Add edges
    for (var i = 0; i < _cells; i++) {
        var from_node = cell_to_node[i]
        if from_node < 0 continue
        var node_x = i mod _w
        var node_y = i div _w
        if _maze[# node_x, node_y] & FIXED continue
        
        for (var dir = 0; dir < 4; dir++) {
            var next_x = node_x + dx[dir]
            var next_y = node_y + dy[dir]
            if next_x >= 0 and next_x < _w and next_y >= 0 and next_y < _h
                and not (_maze[# next_x, next_y] & FIXED) {
                var to_node = cell_to_node[next_x + next_y * _w]
                if to_node == from_node continue
                array_push(nodes[from_node].doors, new MazeDoor(to_node, i, dir))
            }
        }
    }
    
    // Return everything
    return {
        w: _w,
        h: _h,
        nodes: nodes,
        cell_to_node: cell_to_node
    }
}

function generate_with_graph(_maze) {
    
    // Convert to nodes
    var graph = to_graph(_maze)
    var nodes = graph.nodes
    var _w = graph.w
    var _h = graph.h
    var node_count = array_length(nodes)
    
    // Seed the maze
    var unmapped = array_create(node_count)
    for (var i = 0; i < node_count; i++) unmapped[i] = i
    unmapped = array_shuffle(unmapped)
    nodes[array_pop(unmapped)].in_maze = true
    
    while array_length(unmapped) > 0 {
        
        // Get a starting node for this walk
        var start_node = array_pop(unmapped)
        if nodes[start_node].in_maze continue
        var node = start_node
        
        // Walk
        while not nodes[node].in_maze {
            var doors = nodes[node].doors
            var next_door = doors[irandom(array_length(doors)-1)]
            nodes[node].walk_next = next_door
            node = next_door.target
        }
        
        // Carve
        node = start_node
        while not nodes[node].in_maze {
            var next_door = nodes[node].walk_next
            var door_x = next_door.cell mod _w
            var door_y = next_door.cell div _w
            _maze[# door_x, door_y] |= dir_lookup[next_door.dir]
            _maze[# door_x + dx[next_door.dir], door_y + dy[next_door.dir]] |= dir_reverse[next_door.dir]
            nodes[node].in_maze = true
            node = next_door.target
        }
    }
    
    // Remove flags
    for (var _x = 0; _x < _w; _x++)
        for (var _y = 0; _y < _h; _y++)
            _maze[# _x, _y] &= ~FIXED
}

// Only for testing purposes
function put_maze_to_tiles(maze, tilemap, include_isolated_rooms = true) {
    for (var _x = 0; _x < ds_grid_width(maze); _x++) {
        for (var _y = 0; _y < ds_grid_height(maze); _y++) {
            var val = maze[# _x, _y]
            if not include_isolated_rooms and val < 1 {
                tilemap_set(tilemap, 0, _x, _y)
                continue
            }
            tilemap_set(tilemap, val + 1, _x, _y)
        }
    }
}

/*/ Test case for non-node option
randomise()
var start_time = get_timer()
var test_pregen = ds_grid_create(maze_width, maze_height)
ds_grid_clear(test_pregen, 0)
test_pregen[# 0, 0] = EAST | SOUTH
test_pregen[# 0, 1] = EAST | SOUTH | NORTH
test_pregen[# 1, 0] = EAST | SOUTH | WEST
test_pregen[# 1, 1] = EAST | SOUTH | WEST | NORTH
test_pregen[# 3, 4] = EAST
test_pregen[# 3, 6] = EAST
test_pregen[# 3, 8] = EAST
test_pregen[# 3, 10] = EAST
var new_maze = generate(maze_width, maze_height, test_pregen)
put_maze_to_tiles(new_maze, layer_tilemap_get_id("Tiles_Maze"))
ds_grid_destroy(new_maze)
ds_grid_destroy(test_pregen)
var end_time = get_timer()
show_debug_message(end_time - start_time)
// * */

// Test case for node option
randomise()
var start_time = get_timer()
var test_pregen = ds_grid_create(maze_width, maze_height)
ds_grid_clear(test_pregen, 0)
test_pregen[# 0, 0] = EAST | SOUTH
test_pregen[# 0, 1] = EAST | SOUTH | NORTH
test_pregen[# 1, 0] = EAST | SOUTH | WEST
test_pregen[# 1, 1] = EAST | SOUTH | WEST | NORTH
test_pregen[# 3, 4] = EAST
test_pregen[# 3, 6] = EAST
test_pregen[# 3, 8] = EAST
test_pregen[# 3, 10] = EAST
put_maze_to_tiles(test_pregen, layer_tilemap_get_id("Tiles_Pregen"), false)
var maze = ds_grid_create(maze_width, maze_height)
ds_grid_copy(maze, test_pregen)
generate_with_graph(maze)
put_maze_to_tiles(maze, layer_tilemap_get_id("Tiles_Maze"))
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
