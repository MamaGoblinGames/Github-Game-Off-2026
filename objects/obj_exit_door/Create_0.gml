// Inherit the parent event
event_inherited();

home_x = x;
home_y = y;

move_speed = 0.25;
goal_x = home_x;
goal_y = home_y;

function open() {
    goal_x = home_x + move_x;
    goal_y = home_y + move_y;
}