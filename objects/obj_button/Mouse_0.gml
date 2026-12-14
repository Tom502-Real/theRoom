if visible == true && active == true && global.viewsettings == true {
	if buttontype > 2 && buttontype < 6 {
		x = mouse_x;
		if x < (xstart - 150) {
			x = xstart - 150;
		}
		if x > (xstart + 150) {
			x = xstart + 150;
		}
		global.vol[buttontype - 3] = -((xstart - 150 - x)/150);
		ini_open("roomy_settings.ini");
		var dudetext = "SFX";
		if buttontype == 4 {
			dudetext = "Music";
		} else if buttontype == 5 {
			dudetext = "Narrator";
		}
		ini_write_real("Volume", dudetext, global.vol[buttontype - 3]);
		ini_close();
		audio_sound_gain(global.tvstatic, global.vol[0], 0);
		audio_sound_gain(global.music, global.vol[1], 0);
		show_debug_message(global.vol[buttontype - 3]);
	}
}