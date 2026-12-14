if gotplane == true && global.viewsettings == false && layer_get_visible(layer) == true {
	var saycheese = delta_time/1000000;
	x += 4 * (saycheese * 100);
	y -= flyamnt;
	flyamnt += 0.05 * (saycheese * 100);
	if x >= (xstart + 420) {
		scr_narrachain(["Oh hey, you finally got him to leave.", snd_narrator_finallyleave, true, "Serves him right... I KNOW he can pay that rent...", snd_narrator_stupidlandlord, true, "*Ratso chuckle*", snd_ratso_laugh, true, "HEY, WHAT THE-- AAHHHH!!!", snd_narrator_horrormovievictim, true, "*Ratso EVIL laugh*", snd_ratso_EVILlaugh, true, "GET IT OFF! GET THIS FREELOADER OFF OF ME!!!", snd_narrator_freeloaderattack, true, "HELP! ...HELP!!!", snd_narrator_help, true, "Ugh--- AH!", snd_narrator_uglygrunts, true, "*Ratso squeal*", snd_ratso_squeal, true, "*WINDOW SLAMS*", snd_narrator_windowslam, true, "ANNDDDDD STAY OUT!!!", snd_narrator_andstayout, true, "God, being disembodied can be so tough...", snd_narrator_toughdisembody, true]);
		instance_destroy();
	}
}