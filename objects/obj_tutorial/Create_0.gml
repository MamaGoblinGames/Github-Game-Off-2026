tutorial_steps = [
    {
        message: "While lost in a sand storm, you stumble across an ancient\nstructure, revealed by the shifting sands in the storm.\nYou take shelter in what looks like just the tip\nof something much larger, buried and lost to time.\n\nUse [W A S D] to walk around.",
        setup: function() {
            global.controls_status.setAll(false);
            global.controls_status.move = true;
        },
        complete: function() {
            global.controls_status.hints = true;
        },
        checkCompleted: function(tutorial_info) {
            var player = tutorial_info.player;
            var initial_pos = tutorial_info.initial_pos;
            var title_screen = tutorial_info.title_screen;
            // check if they've walked at least 2 tiles in each directiond
            if (!instance_exists(player) || !initial_pos.set) return false;
            if (!title_screen.fading_title_out) {
                var walked_far_enough = point_distance(player.x, player.y, initial_pos.x, initial_pos.y) > 16;
                if (walked_far_enough) {
                    title_screen.fading_title_out = true;
                }
            }
            else if (title_screen.title_alpha > 0) {
                // fade out
                title_screen.title_alpha = max(0, title_screen.title_alpha - 0.025);
                layer_sprite_alpha(title_screen.title_image, title_screen.title_alpha);
                layer_sprite_alpha(title_screen.title_image_crisp, title_screen.title_alpha);
                layer_text_alpha(title_screen.title_text, title_screen.title_alpha);
            
                if (title_screen.title_alpha <= 0) {
                    layer_set_visible(title_screen.title_layer, false);
                    title_screen.fading_title_out = false;
                    return true;
                }
            }
            return false;
        },
    }, {
        message: "Walk over to the glyph tablets laying on the floor to the right.\nHit [R] to view (then [ESC] to close) or [E] to pick up.\n\nTry picking one as many tablets as you can.",
        setup: function() {
            global.controls_status.inspect = true;
            global.controls_status.pick_up = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count == tutorial_info.player._inventory.maxTablets) {
                return true;
            }
            return false;
        },
    },
    {
        message: "You can only hold 3 items at a time.\nPressing [Q] will drop the first item you're holding.\n\n Drop all 3 tablets before we move on.",
        setup: function() {
            global.controls_status.put_down = true;
            global.controls_status.pick_up = false;
        },
        complete: function() {
            global.controls_status.pick_up = true;
            global.controls_status.interact = true;
        },
        checkCompleted: function(tutorial_info) {
            var tablet_count = array_length(tutorial_info.player._inventory.tablets);
            if (tablet_count == 0) {
                return true;
            }
            return false;
        },
    },
    {
        message: "You can light your torch by touching it to a lit flame.\nYour torch burns out, so you'll need to relight it often.\n\nGo light it on one of the braziers.",
        checkCompleted: function(tutorial_info) {
            return tutorial_info.player_torch.light.radius > 0;
        },
    },
    {
        message: "Try using [E] to light one of the wall torches.\nYou can also use [R] on a lit wall torch to put it out.\nWall torches burn out slowly on their own.",
        setup: function() {
            global.controls_status.torch = true;
        },
        checkCompleted: function(tutorial_info) {
            var lit = false;
            with tutorial_info.wall_torch {
                if (light.radius > 0) {
                    lit = true;
                }
            }
            return lit;
        },
    },
    {
        message: "Parts of the maze can shift in the dark.\nThere might be times when you want this to happen.\nHide your torch by holding [SPACE].",
        setup: function() {
            global.tutorial_info.waiting_for_space = true;
        },
        complete: function() {
            global.tutorial_info.waiting_for_space = false;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.space_pressed;
        },
    },
    {
        message: "Press [SHIFT] to view your shift cipher wheel.\nPress [A] and [D] to rotate your shift cipher wheel.",
        setup: function() {
            global.controls_status.cipher = true; 
            global.tutorial_info.waiting_for_shift = true;
        },
        complete: function() {
            global.tutorial_info.waiting_for_shift = false;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.shift_pressed;
        },
    },
    {
        message: "You'll learn more about using your wheel later. Press [ESC] to close.",
        setup: function() {
            global.tutorial_info.waiting_for_esc = true;
        },
        complete: function() {
            global.tutorial_info.waiting_for_esc = false;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.esc_pressed;
        },
    },
    {
        message: "To enter the next level of the maze, you'll need to place the correct\nglyphs on the pedestals. It's not as simple as matching the glyphs.\nYou'll need the cypher key to know how many times to turn your\ncipher wheel. Inspect the gray cipher key tablet to determine the number\nof turns or use an already solved glyph pair to determine it.\nUse [E] to place or remove a tablet from a pedestal.",
        setup: function() {
            global.controls_status.setAll(true);
            global.tutorial_info.hide_hover_text = false;
            layer_set_visible("ControlsUILayer", true);
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.exit_door.moved;
        },
    },
    {
        message: "You've solved your first shift cipher code. Use [E] to descend the stairs\ndeeper into the Shifting Pantheon and discover the Crypt of the Old Gods.\n\nBeware of what lurks in the dark.\nBeware of the shifting maze.\nEach floor's maze is larger than the last.",
        complete: function() {
            global.controls_status.setAll(true);
        },
        checkCompleted: function(tutorial_info) {
            return global.level > 0;
        },
    },
    {
        checkCompleted: function(tutorial_info) {
            var player = tutorial_info.player;
            var initial_pos = tutorial_info.initial_pos;
            // check if they've walked at least 2 tiles in each directiond
            if (!instance_exists(player) || !initial_pos.set) return false;
            var walked_far_enough = point_distance(player.x, player.y, initial_pos.x, initial_pos.y) > 80;
            show_debug_message($"walked enough: {walked_far_enough}")
            if (walked_far_enough) {
                return true;
            }
            return false;
        }
    },
    {
        message: "Hit [M] to switch to the map view.\nThe map will let you see lit areas,\nincluding any torches you've lit along the path.\n\nHit [M] again to zoom back in",
        setup: function() {
            global.controls_status.map = true;
            global.tutorial_info.waiting_for_m = true;
        },
        complete: function() {
            global.tutorial_info.waiting_for_m = false;
        },
        checkCompleted: function(tutorial_info) {
            return tutorial_info.m_pressed >= 2;
        },
    },
];
current_tutorial_step_i = -1;
current_tutorial_step = tutorial_steps[0];
tutorial_complete = global.level > 0;
function next_tutorial_step() {
    current_tutorial_step_i++;
    if (current_tutorial_step_i >= array_length(tutorial_steps)) {
        tutorial_complete = true;
        layer_set_visible("ControlsUILayer", true);
        layer_set_visible("TutorialUILayer", false);
        layer_set_visible("TitleScreen", false);
    } else {
        current_tutorial_step = tutorial_steps[current_tutorial_step_i];
        
        if (struct_exists(current_tutorial_step, "setup")) {
            current_tutorial_step.setup();
        }
        
        if (struct_exists(current_tutorial_step, "message") && current_tutorial_step.message != "") {
            layer_set_visible("TutorialUILayer", true);
            global.tutorials_text.set(current_tutorial_step.message);
        }
        else { // for "steps" that wait for a trigger
            layer_set_visible("TutorialUILayer", false);
            global.tutorials_text.set("");
        }
    }
}

function skip_to_step(i) {
    while(i > current_tutorial_step_i) {
        next_tutorial_step();
    }
}

global.tutorials_text = {
    _standard_text: "",
    _get_text_id: function () { // function instead of storing the value directly in case it changes
        return layer_text_get_id("TutorialUILayer", "TutorialText");
    },
    set: function(str) {
        layer_text_text(_get_text_id(), str);
    },
    reset: function() {
        layer_text_text(_get_text_id(), _standard_text);
    },
};

layer_set_visible("ControlsUILayer", false);
layer_set_visible("TutorialUILayer", true);
layer_set_visible("HintsUILayer", false);