var maze_rooms_across = level == 0 ? 1 : (3 + 2*level);
room_width = global.room_chunk_size_pixels * maze_rooms_across;
room_height = room_width;

show_debug_message($"level={level}; rooms_across={maze_rooms_across}");

global.shadow_casters = tag_get_asset_ids("shadow_caster", asset_object);
array_push(global.shadow_casters, global.wall_tilemap);

maze_width = floor(room_width/tile_size/room_chunk_size);
maze_height = floor((room_height/tile_size/room_chunk_size));
global.maze_center_chunk = {
    xPos: floor(maze_width/2),
    yPos: floor(maze_height/2),
    xPixels: floor(maze_width/2) * global.room_chunk_size_pixels,
    yPixels: floor(maze_height/2) * global.room_chunk_size_pixels,
};

show_debug_message($"tile_size={tile_size}; room_chunk_size={room_chunk_size}; room_width={room_width}; room_height={room_height}; maze_width={maze_width}; maze_height={maze_height}");

/* Maze generation */
if (asset_has_tags(room, "dynamic-maze", asset_room)) {
    show_debug_message("[MAZE GEN] generating maze");
    var maze = ds_grid_create(maze_width, maze_height);
    ds_grid_clear(maze, 0);
    
    var maze_fixed_rooms = ds_grid_create(maze_width, maze_height);
    ds_grid_clear(maze_fixed_rooms, noone);
    
    if (level > 0) {
      maze[# global.maze_center_chunk.xPos, global.maze_center_chunk.yPos] = NORTH | SOUTH | EAST | WEST;
      maze_fixed_rooms[# global.maze_center_chunk.xPos, global.maze_center_chunk.yPos] = rm_centre;
      
      // shrine 1
      var shrine1_x = 0;
      var shrine1_y = 0;
      maze[# 0, 0] = SOUTH;
      maze_fixed_rooms[# 0, 0] = rm_shrine_1;
      
      generate_with_graph(maze);
    }
    else {
        maze[# 0, 0] = FIXED;
        maze_fixed_rooms[# 0, 0] = rm_centre_starter;
    }
    
    for (var i = 0; i < array_length(global.flattened_chunk_options); i++) {
        RoomLoader.DataInit(global.flattened_chunk_options[i]);
    }
    
    put_maze_to_room_chunks(maze, maze_fixed_rooms);
    ds_grid_destroy(maze);
    ds_grid_destroy(maze_fixed_rooms);
    obj_player.x = global.maze_center_chunk.xPixels + tile_size*4;
    obj_player.y = global.maze_center_chunk.yPixels + tile_size*4;
}

global.wall_tilemap = layer_tilemap_get_id("Tiles_Wall");

global.controls_text.reset();

resetCamera();
obj_wall_outliner_lines.build();
