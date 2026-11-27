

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
