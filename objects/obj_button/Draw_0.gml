var toolazytocheckagain = false;
if buttontype > 2 && buttontype < 6 {
	draw_line_width_color(xstart - 150, y, xstart + 150, y, 4, c_black, c_maroon);
	toolazytocheckagain = true;
}
draw_self();
if dohighlight == true {
	var putthisback = gpu_get_blendmode();
	gpu_set_blendmode(bm_add);
	draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, c_white, 0.75);
	gpu_set_blendmode(putthisback);
}
if toolazytocheckagain == true {
	var thetext = "";
	if buttontype == 3 {
		thetext = "SFX ";
	} else if buttontype == 4 {
		thetext = "Music ";
	} else {
		thetext = "Narrator ";
	}
	thetext += string(round((global.vol[buttontype - 3] * 150)/3)) + "%";
	draw_set_valign(fa_middle);
	draw_text(x, y, thetext);
	draw_set_valign(fa_top);
}
if buttontype == 7 {
	var betterputback = draw_get_valign();
	draw_set_valign(fa_middle);
	draw_text(x, y, "Replay");
	draw_set_valign(betterputback);
}