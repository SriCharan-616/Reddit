function scr_load_level(json_text, offsetX, offsetY) {
    var lvl_data = json_parse(json_text);
    var tileSize = 16;

    for ( y = 0; y < lvl_data.height; y++) {
        for ( x = 0; x < lvl_data.width; x++) {
            var tile_id = lvl_data.tiles[y][x];
            var xx = offsetX + x * tileSize + 8;
            var yy = offsetY + y * tileSize + 8;
            var objToPlace;

            switch(tile_id) {
                case 0: objToPlace = obj_floor; break;
                case 1: objToPlace = obj_wall; break;
                default: objToPlace = obj_floor; break;
            }
            instance_create_depth(xx, yy, 0, objToPlace);
        }
    }

    for (var i = 0; i < array_length(lvl_data.goals); i++) {
        var g = lvl_data.goals[i];
        instance_create_depth(offsetX + g.x * tileSize + 8, offsetY + g.y * tileSize + 8, -10, obj_goal);
    }

    for (var i = 0; i < array_length(lvl_data.boxes); i++) {
        var b = lvl_data.boxes[i];
        var box_inst = instance_create_depth(offsetX + b.x * tileSize + 8, offsetY + b.y * tileSize + 8, -20, obj_box);
        box_inst.goalX = lvl_data.goals[i].x;
        box_inst.goalY = lvl_data.goals[i].y;
    }

    var p = lvl_data.player; 
	instance_create_depth(offsetX + p.x * tileSize + 8, offsetY + p.y * tileSize + 8, -30, obj_player); 
	obj_player.lvl_data = lvl_data;
	
	var padOffsetX = 500;  // random(make sure it does not overlap with tiles)
    var padOffsetY = 500; 

    
    // --- D-pad arrows ---
	var dpad_center_x = padOffsetX + 18;
	var dpad_center_y = padOffsetY + 18;
	var dpad_spacing = 10; // adjust to taste

	instance_create_depth(dpad_center_x - dpad_spacing, dpad_center_y, 0, obj_left);
	instance_create_depth(dpad_center_x + dpad_spacing, dpad_center_y, 0, obj_right);
	instance_create_depth(dpad_center_x, dpad_center_y - dpad_spacing, 0, obj_up);
	instance_create_depth(dpad_center_x, dpad_center_y + dpad_spacing, 0, obj_down);
	
	// --- Action buttons ---
	instance_create_depth(padOffsetX + 50, padOffsetY + 10, 0, Button_A);
	instance_create_depth(padOffsetX + 50, padOffsetY + 26, 0, Button_B);
}


