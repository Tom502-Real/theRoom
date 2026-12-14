if obj_player.takencareof == false && global.narraboss == false {
	var disdaoneboss = instance_place(x, y, obj_prop);
	if disdaoneboss.propid == 1 {
		with obj_player {
			canmove = false;
		}
		scr_narrashutup();
		takencareof = true;
		audio_play_sound(snd_bashbreak, 1, false, global.vol[0], 0, 0.6);
		disdaoneboss.sprite_index = spr_withered_planttub;
		with obj_gamecontrol {
			huhtimes = 2;
			huhtimer = 3;
		}
		obj_player.takencareof = true;
	}
}