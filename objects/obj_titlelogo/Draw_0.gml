draw_self();
draw_set_alpha(nexttimer);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_color(c_white);
draw_set_alpha(1);
if dothelogo == true {
	draw_sprite(spr_tomlogo, 0, room_width/2, room_height/2);
}
if didthelogo == true && textdone == false {
	draw_set_valign(fa_middle);
	draw_text_ext(room_width/2, room_height/2, "If you are NOT playing this game on itch.io, then that means the game has been stolen. Please report that website and come play on itch instead! Thank you!", 30, 480);
	draw_set_valign(fa_top);
}