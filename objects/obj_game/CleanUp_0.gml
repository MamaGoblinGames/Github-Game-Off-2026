if surface_exists(global.lighting_surface) surface_free(global.lighting_surface)
if buffer_exists(global.lighting_buffer) buffer_delete(global.lighting_buffer)
    
part_system_destroy(global.ps_bugs);
part_type_destroy(global.pt_bug);