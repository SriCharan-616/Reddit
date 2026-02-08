var cam_w = 5 * 16; //must be odd
var cam_h = 5 * 16;
var GAME_RATIO = 0.5;
var PAD_RATIO = 0.5;



//window_set_size(surface_get_width(application_surface), surface_get_height(application_surface));

//getting application size as it scales fully i guess (works for now)
view_enabled = true;
var sw = surface_get_width(application_surface);
var sh = surface_get_height(application_surface);

//surface_resize(application_surface, sw, sh);


var game_w = sw;
var game_h = sh * GAME_RATIO - 10;


// create camera
var camera_game = camera_create_view(0, 0, cam_w, cam_h,0,obj_player,-1,-1,40,40);

if (sh > sw){
	var camera_gamepad = camera_create_view(500, 500, 60, 38);
	var camera_chat = camera_create_view(3000,3000,23,23);


	// assign to view 
	view_set_camera(0, camera_game);
	view_set_camera(1, camera_gamepad);
	view_set_camera(2, camera_chat);



	// set viewport position and size
	view_set_xport(0, 0);
	view_set_yport(0, 10);
	view_set_wport(0, game_w);
	view_set_hport(0, game_h);


	view_set_xport(1, 0);
	view_set_yport(1, sh * GAME_RATIO + 80);
	view_set_wport(1, sw * PAD_RATIO);
	view_set_hport(1, sh * GAME_RATIO - 160);


	view_set_xport(2, sw * PAD_RATIO);
	view_set_yport(2, sh * GAME_RATIO + 10);
	view_set_wport(2, sw * PAD_RATIO);
	view_set_hport(2, sh * GAME_RATIO - 10);

	view_set_visible(0, true);
	view_set_visible(1, true);
	view_set_visible(2, true);
}
else{
	var camera_chat = camera_create_view(3000,3000,23,23);
	
	view_set_camera(0, camera_game);
	view_set_camera(2, camera_chat);
	
	view_set_xport(0, 0);
	view_set_yport(0, 0);
	view_set_wport(0, sw / 2);
	view_set_hport(0, sh);
	
	view_set_xport(2, sw / 2);
	view_set_yport(2, 0);
	view_set_wport(2, sw / 2);
	view_set_hport(2, sh);
	
	view_set_visible(0, true);
	view_set_visible(2, true);
}