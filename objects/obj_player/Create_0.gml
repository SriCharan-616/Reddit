tileSize = 16;

// Derive grid from current position (origin = middle center)
grid_x = floor((x - tileSize / 2) / tileSize);
grid_y = floor((y - tileSize / 2) / tileSize);

// Movement
target_x = x;
target_y = y;

moving = false;
point = 0;
move_speed = 3.2;
move_point = 12

// Sprites
sprite_idle = idle;   // 1 frame
sprite_walk = walk;   // 4 frames

sprite_index = sprite_idle;
image_speed = 0;
image_index = 0;
image_xscale = 1;

