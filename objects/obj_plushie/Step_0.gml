if imfalling == true && global.viewsettings == false && layer_get_visible(layer) == true {
	var voncog = delta_time/10000;
	y += (2 * voncog);
	var thisfar = ystart;
	if x <= 385 && x >= 362 {
		thisfar += 30;
	}
	if y > thisfar {
		y = thisfar;
		imfalling = false;
		if y > ystart {
			with obj_rockson {
				visible = true;
				poofing = true;
				audio_play_sound(snd_poof, 1, false, global.vol[0]);
				scr_narrachain(["YOU WON?!?!", snd_narrator_huhyouwon, true, "AND YOU GOT ROCK THE ROCK ROCKSON?!?!?!", snd_narrator_rockson, true, "I THOUGHT I RIGGED IT TO-", snd_narrator_cheatercheater, true, "Erm, I thought I made it very fair. Yesyes good job.", snd_narrator_slipup, true]);
			}
			instance_destroy();
		}
	}
}