var maze_rooms_across = level == 0 ? 1 : (3 + 2*level);
room_width = global.room_chunk_size_pixels * maze_rooms_across;
room_height = room_width;

instance_create_layer(0,0, "Lighting_Comp", obj_screen_fader);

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
        
        var half_point = floor(maze_width/2);
        var full_point = maze_width - 1;
        
        /* Shrine positions:
         * 0 1 2
         * 4   3
         * 5 6 7
         */
        // shrine 0
        maze[# 0, 0] = EAST;
        maze_fixed_rooms[# 0, 0] = rm_shrine_0;
        // shrine 1
        maze[# half_point, 0] = SOUTH;
        maze_fixed_rooms[# half_point, 0] = rm_shrine_1;
        // shrine 2
        maze[# full_point, 0] = SOUTH;
        maze_fixed_rooms[# full_point, 0] = rm_shrine_2;
        // shrine 3
        maze[# full_point, half_point] = WEST;
        maze_fixed_rooms[# full_point, half_point] = rm_shrine_3;
        // shrine 4
        maze[# 0, half_point] = EAST;
        maze_fixed_rooms[# 0, half_point] = rm_shrine_4;
        // shrine 5
        maze[# 0, full_point] = NORTH;
        maze_fixed_rooms[# 0, full_point] = rm_shrine_5;
        // shrine 6
        maze[# half_point, full_point] = NORTH;
        maze_fixed_rooms[# half_point, full_point] = rm_shrine_6;
        // shrine 7
        maze[# full_point, full_point] = WEST;
        maze_fixed_rooms[# full_point, full_point] = rm_shrine_7;
      
        generate_with_graph(maze);
    }
    else {
        maze[# 0, 0] = FIXED;
        maze_fixed_rooms[# 0, 0] = rm_centre_starter;
    }
    global.pause_player_controls = false;
    
    for (var i = 0; i < array_length(global.flattened_chunk_options); i++) {
        RoomLoader.DataInit(global.flattened_chunk_options[i]);
    }
    
    put_maze_to_room_chunks(maze, maze_fixed_rooms);
    ds_grid_destroy(maze);
    ds_grid_destroy(maze_fixed_rooms);
    obj_player.x = global.maze_center_chunk.xPixels + tile_size*8;
    obj_player.y = global.maze_center_chunk.yPixels + tile_size*4;
    global.player_initial_pos = {
        x: obj_player.x,
        y: obj_player.y,
        set: true,
    };
}

global.wall_tilemap = layer_tilemap_get_id("Tiles_Wall");

if level == 0 {
    global.tutorials_text.set("use [wasd] to walk around");
    global.controls_status.setAll(false);
    global.controls_status.move = true;
}
else {
    global.controls_text.reset();
    global.controls_status.setAll(true);
}

resetCamera();
obj_wall_outliner_lines.build();
