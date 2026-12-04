var base_w = 1366;
var base_h = 768;
var aspect = base_w / base_h ; // get the GAME aspect ratio

if (display_get_width() < display_get_height())
{
    //portrait
    var ww = min(base_w, display_get_width());
    var hh = ww / aspect;
}
else
{
    //landscape
    var hh = min(base_h, display_get_height());
    var ww = hh * aspect;
}

surface_resize(application_surface, ww, hh);
//display_set_gui_size(ww, hh); 
display_set_gui_size(-1, -1);

disp_W = room_width; // ww; //display_get_width();
disp_H = room_height; // hh; // display_get_height();

disp_GUI_W = ww;
disp_GUI_H = hh;

font_size = disp_W / 1366;
GetRealDisplay();

/*
show_message(string(disp_W) + " x " + string(disp_H));
show_message(string(display_get_gui_width()) + " x" + string(display_get_gui_height()));
*/
