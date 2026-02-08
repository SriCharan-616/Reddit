var ww = window_get_width();
var wh = window_get_height();
var dw = display_get_width()
var dh = display_get_height()
// Get surface and GUI dimensions for comparison
var sw = surface_get_width(application_surface);
var sh = surface_get_height(application_surface);
var gw = display_get_gui_width();
var gh = display_get_gui_height();

// Draw the information to the screen
draw_text(20, 20,  "Window Size:  " + string(ww) + " x " + string(wh));
draw_text(20, 50,  "App Surface:  " + string(sw) + " x " + string(sh));
draw_text(20, 80,  "GUI Layer:    " + string(gw) + " x " + string(gh));
draw_text(20, 100,  "dispay:    " + string(dw) + " x " + string(dh));

