var stopwatch = delta_time/1000000;
if talktime > 0 && global.viewsettings == false {
	talktime -= stopwatch;
	if global.talkingnoise != noone {
		var correctvol = global.vol[2];
		if audio_sound_get_asset(global.talkingnoise) == snd_bang || audio_sound_get_asset(global.talkingnoise) == snd_forcefield {
			correctvol = global.vol[0];
		}
		audio_sound_gain(global.talkingnoise, correctvol);
		//show_debug_message(global.vol[2]);
		//show_debug_message(audio_sound_get_gain(global.talkingnoise));
	}
	if talktime <= 0 {
		var repeatit = false;
		if saythatagain == true {
			repeatit = true;
		}
		show_debug_message("Mr. Boss sir, repeat is " + string(repeatit) + " and talkingnoise is " + string(audio_sound_get_asset(global.talkingnoise)));
		global.talkingnoise = noone;
		showtext = "";
		talktime = 0;
		istalking = false;
		//if repeatit == true {
		//	scr_narratalk("*Muffled talking*", snd_narrator_mumblejibber, false);
		//}
		if sayarray == true {
			if repeatit == false {
				talkspot += 3;
			}
			if array_length(thingstosaytoyourplayer) - 1 > talkspot {
				scr_narratalk(thingstosaytoyourplayer[talkspot], thingstosaytoyourplayer[talkspot + 1], thingstosaytoyourplayer[talkspot + 2]);
			} else {
				talkspot = 0;
				sayarray = false;
				thingstosaytoyourplayer = [];
			}
		}
	}
}