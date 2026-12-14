if global.titleactive == true && global.viewsettings == false && (global.endingtimes[0] != -1 || global.endingtimes[1] != -1 || global.endingtimes[2] != -1) {
	var checkcycle = global.endingtimes;
	var learntocount = 0;
	repeat(3) {
		if checkcycle[learntocount] == -1 {
			checkcycle[learntocount] = "--.--";
		} else {
			checkcycle[learntocount] = string(checkcycle[learntocount]);
		}
		learntocount++;
	}
	draw_text_ext(480, 25, "GOOD ENDING - " + checkcycle[0] + " BAD ENDING - " + checkcycle[1] + " SECRET ENDING - " + checkcycle[2], 30, room_width);
}
if ending == true {
	if endtime >= 2 {
		var endcardspr = asset_get_index("spr_endingcard_" + global.endingtype);
		show_debug_message(string("spr_endingcard_" + global.endingtype));
		draw_sprite(endcardspr, 0, cameraaddx, 0);
		draw_text_ext(cameraaddx + 150, 270, "Final time - " + string(speedtime), 30, 180);
	} else {
		draw_set_alpha(endtime);
		draw_rectangle(0, 0, cameraaddx + 960, room_height, false);
		draw_set_alpha(1);
	}
}