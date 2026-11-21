var dx = x - old_x;
var dy = y - old_y;

moved = dx != 0 || dy != 0;

if (lit){
    lit = false;
    paused = false;
}