
if (x != goal_x || y != goal_y){
    x = lerp(x, goal_x, move_speed);
    y = lerp(y, goal_y, move_speed);
    if (round(x) == goal_x && round(y) == goal_y)
    {
        x = goal_x;
        y = goal_y;
    }
        
}