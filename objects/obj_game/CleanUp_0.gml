if surface_exists(global.lighting_surface) surface_free(global.lighting_surface)
    
part_system_destroy(global.ps_bugs);
part_type_destroy(global.pt_bug);