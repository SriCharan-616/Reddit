// =================================================
// 1. MOVE TOWARD TARGET (LOCK INPUT)
// =================================================
if (moving)
{
    point++;
	
	if (point % move_point == 0)
    {
        x += sign(target_x - x) * move_speed;
        y += sign(target_y - y) * move_speed;
    }

    if (point >= 60)
    {
        x = target_x;
        y = target_y;

        point = 0;
        moving = false;
		exit
    }
	
    sprite_index = sprite_walk;
    image_speed = 0;
    image_index = floor(point / move_point);

    

    exit;
}

// =================================================
// 2. IDLE
// =================================================
sprite_index = sprite_idle;
image_index = 0;
image_speed = 0;

// =================================================
// 3. INPUT
// =================================================
var moveX = 0;
var moveY = 0;

if (keyboard_check_pressed(vk_left))  moveX = -1;
if (keyboard_check_pressed(vk_right)) moveX = 1;
if (keyboard_check_pressed(vk_up))    moveY = -1;
if (keyboard_check_pressed(vk_down))  moveY = 1;

// Prevent diagonal
if (moveX != 0) moveY = 0;
if (moveX == 0 && moveY == 0) exit;

// Flip sprite
if (moveX != 0) image_xscale = sign(moveX);


// =================================================
// 4. NEXT GRID
// =================================================
var nextX = grid_x + moveX;
var nextY = grid_y + moveY;

// =================================================
// 5. BOUNDS + WALLS
// =================================================
if (nextX < 0 || nextX >= lvl_data.width)  exit;
if (nextY < 0 || nextY >= lvl_data.height) exit;
if (lvl_data.tiles[nextY][nextX] == 1) exit;

// =================================================
// 6. BOX CHECK
// =================================================
var hitBox = noone;

for (var i = 0; i < instance_number(obj_box); i++)
{
    var b = instance_find(obj_box, i);
    if (b.grid_x == nextX && b.grid_y == nextY)
    {
        hitBox = b;
        break;
    }
}

if (hitBox != noone)
{
    var boxNextX = nextX + moveX;
    var boxNextY = nextY + moveY;

    if (boxNextX < 0 || boxNextX >= lvl_data.width)  exit;
    if (boxNextY < 0 || boxNextY >= lvl_data.height) exit;
    if (lvl_data.tiles[boxNextY][boxNextX] == 1) exit;

    for (var i = 0; i < instance_number(obj_box); i++)
    {
        var b = instance_find(obj_box, i);
        if (b.grid_x == boxNextX && b.grid_y == boxNextY)
        {
            exit;
        }
    }

    // Commit box movement (smooth)
    hitBox.grid_x = boxNextX;
    hitBox.grid_y = boxNextY;

    hitBox.target_x = boxNextX * tileSize + tileSize / 2;
    hitBox.target_y = boxNextY * tileSize + tileSize / 2;

    hitBox.moving = true;
    hitBox.point = 0;
}

// =================================================
// 7. ACCEPT PLAYER MOVE
// =================================================
grid_x = nextX;
grid_y = nextY;

target_x = grid_x * tileSize + tileSize / 2;
target_y = grid_y * tileSize + tileSize / 2;

moving = true;
point = 0;
