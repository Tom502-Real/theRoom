if global.viewsettings == false && (gotten == true || layer_get_visible(layer) == true) && global.canexit == true && visible == true {
	gotten = true;
	if didmystuff == false {
		if sprite_index == spr_keyitem {
			with obj_prop {
				if propid == 7 {
					special = true;
				}
			}
			audio_play_sound(snd_ripkey, 1, false, global.vol[0]);
			scr_narrachain(["Did... did you just rip out the map key?!", snd_narrator_yesyourippedoutthemapkey, true, "I... I worked really hard on that...", snd_narrator_hardworker, true]);
		}
		if sprite_index == spr_paper {
			scr_narrashutup();
			global.gotpaper = true;
			global.narradistract = false;
			global.distractable = false;
			audio_play_sound(snd_ripkey, 1, false, global.vol[0]);
			global.canexit = false;
		}
		didmystuff = true;
	}
	global.driggydrag = id;
}