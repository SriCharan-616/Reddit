tileSize = 16;

// Derive grid from current placement
grid_x = floor((x - tileSize / 2) / tileSize);
grid_y = floor((y - tileSize / 2) / tileSize);

target_x = x;
target_y = y;

moving = false;
point = 0;
move_speed = 3.2;
move_point = 12;