obj_player.hp -= 1;
scr_narrashutup();
if obj_player.hp == 2 {
	scr_narratalk("HA! GOTTEM!!!", snd_narrator_hagottem, false);
} else if obj_player.hp == 1 {
	scr_narratalk("Oop, down to your LAST HEART ALREADY?!! BUT WE WERE JUST GETTING STARTED!", snd_narrator_justgettingstarted, false);
} else if obj_player.hp == 0 {
	global.narraboss = false;
	scr_narrashutup();
	with obj_player {
		canmove = false;
	}
	with obj_gamecontrol {
		ending = true;
		depth = -999998;
		audio_play_sound(snd_whitefade, 1, false, global.vol[0]);
	}
}
instance_destroy();