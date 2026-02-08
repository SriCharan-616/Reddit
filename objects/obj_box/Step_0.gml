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
    }
}
