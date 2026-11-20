// Inherit the parent event
event_inherited();

home_x = x;
home_y = y;

move_speed = .1;
move_x = 0;
move_y = 16*4;
goal_x = home_x;
goal_y = home_y;


function interact() {
    if(x == home_x && y == home_y)
    {
        goal_x = home_x + move_x;
        goal_y = home_y + move_y;
    }
        
    else
    {
        goal_x = home_x;
        goal_y = home_y;
    }
        
}