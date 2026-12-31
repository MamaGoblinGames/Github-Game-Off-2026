// Bitmask because Reddit says so
#macro NORTH 1
#macro EAST 2
#macro SOUTH 4
#macro WEST 8
#macro VISITED 16
#macro FIXED 16
#macro BLOCKED 32
global.dir_lookup = [NORTH, EAST, SOUTH, WEST]
global.dir_reverse = [SOUTH, WEST, NORTH, EAST]
global.dir_delookup = [undefined, 0, 1, undefined, 2, undefined, undefined, undefined, 3]
global.dx = [0, 1, 0, -1]
global.dy = [-1, 0, 1, 0]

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
            var next_x = path_x + global.dx[dir]
            var next_y = path_y + global.dy[dir]
            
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
            var next_x = path_x + global.dx[dir]
            var next_y = path_y + global.dy[dir]
            
            done = maze[# next_x, next_y] != 0
            
            // Additive connection bits :P
            maze[# path_x, path_y] |= global.dir_lookup[dir] | VISITED
            maze[# next_x, next_y] |= global.dir_reverse[dir] | VISITED
            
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
                if not (val & global.dir_lookup[dir]) continue
                var stub_x = _x + global.dx[dir]
                var stub_y = _y + global.dy[dir]
                if _maze[# stub_x, stub_y] & FIXED continue
                _maze[# stub_x, stub_y] |= global.dir_reverse[dir]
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
                if not (member_val & global.dir_lookup[dir]) continue
                var next = (member_x + global.dx[dir]) + (member_y + global.dy[dir]) * _w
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
            var next_x = node_x + global.dx[dir]
            var next_y = node_y + global.dy[dir]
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
    randomise()
    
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
            _maze[# door_x, door_y] |= global.dir_lookup[next_door.dir]
            _maze[# door_x + global.dx[next_door.dir], door_y + global.dy[next_door.dir]] |= global.dir_reverse[next_door.dir]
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

global.chunk_options = [
    tag_get_asset_ids("chunk-none", asset_room), // no room
    tag_get_asset_ids("chunk-none", asset_room), // isolated room
    tag_get_asset_ids("chunk-n", asset_room),
    tag_get_asset_ids("chunk-e", asset_room),
    tag_get_asset_ids("chunk-ne", asset_room),
    tag_get_asset_ids("chunk-s", asset_room),
    tag_get_asset_ids("chunk-ns", asset_room),
    tag_get_asset_ids("chunk-es", asset_room),
    tag_get_asset_ids("chunk-nes", asset_room),
    tag_get_asset_ids("chunk-w", asset_room),
    tag_get_asset_ids("chunk-nw", asset_room),
    tag_get_asset_ids("chunk-ew", asset_room),
    tag_get_asset_ids("chunk-new", asset_room),
    tag_get_asset_ids("chunk-sw", asset_room),
    tag_get_asset_ids("chunk-nsw", asset_room),
    tag_get_asset_ids("chunk-esw", asset_room),
    tag_get_asset_ids("chunk-nesw", asset_room),
];
global.chunk_tag_to_type = {
    "chunk-none": FIXED,
    "chunk-n": NORTH,
    "chunk-e": EAST,
    "chunk-ne": NORTH | EAST,
    "chunk-s": SOUTH,
    "chunk-ns": NORTH | SOUTH,
    "chunk-es": EAST | SOUTH,
    "chunk-nes": NORTH | EAST | SOUTH,
    "chunk-w": WEST,
    "chunk-nw": NORTH | WEST,
    "chunk-ew": EAST | WEST,
    "chunk-new": NORTH | EAST | WEST,
    "chunk-sw": SOUTH |  WEST,
    "chunk-nsw": NORTH | SOUTH | WEST,
    "chunk-esw": EAST | SOUTH | WEST,
    "chunk-nesw": NORTH | EAST | SOUTH | WEST,
};

global.flattened_chunk_options = script_execute_ext(array_concat, chunk_options);

function put_maze_to_room_chunks(maze, fixed_rooms) {
    RoomLoader.LayerBlacklistSet(["Background"]);
    for (var _x = 0; _x < ds_grid_width(maze); _x++) {
        for (var _y = 0; _y < ds_grid_height(maze); _y++) {
            var val = maze[# _x, _y];
            var chunk = fixed_rooms[# _x, _y];
            var _i = val + 1;
            if (chunk == noone) { // pick a random room of the right type
                var chunk_candidates = global.chunk_options[_i];
                var chunk_candidates_length = array_length(chunk_candidates);
                var random_chunk_i = irandom_range(0,chunk_candidates_length-1);
                chunk = chunk_candidates[random_chunk_i];
            }
            var _chunk_x = _x*global.room_chunk_size_pixels;
            var _chunk_y = _y*global.room_chunk_size_pixels;
            var _payload = RoomLoader.TopLeft().Load(chunk, _chunk_x, _chunk_y);
            
            var _tablets = _payload.GetInstances(obj_tablet)
            if array_length(_tablets) > 0 {
                var _tablet = _tablets[0]
                if _tablet.has_light {
                   var _tablet_light = _payload.GetInstances(obj_point_light)[0]
                   if instance_exists(_tablet) and instance_exists(_tablet_light)
                       _tablet.light = _tablet_light
                }
                _tablet.gods = _payload.GetInstances(obj_statue)
                _tablet.lights = _payload.GetInstances(obj_point_light)
            }
        }
    }
}