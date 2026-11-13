state = "closed";       // "closed", "opening", "open", "closing"
anim_progress = 0;      // 0 = hidden (bottom), 1 = fully shown
anim_speed = 0.08;      // Set somewhere between 0.05 (slower) and 0.15 (faster)
slide_distance = 240;   // Pixels below resting spot
y_offset = slide_distance;
layer_set_visible("TabletUILayer", false); // Hide layer on create