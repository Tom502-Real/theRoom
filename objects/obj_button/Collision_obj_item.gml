if thatguy == true && layer_get_visible(layer) == true && global.viewsettings == false {
	var thedude = ds_list_create();
	ds_list_clear(thedude);
	instance_place_list(x, y, obj_item, thedude, true);
	var winner = instance_place(x, y, obj_item);
	var counteratk = 0;
	repeat(ds_list_size(thedude)) {
		if thedude[|counteratk].gotten == true && thedude[|counteratk].id == global.driggydrag {
			winner = thedude[|counteratk];
		}
		counteratk += 1;
	}
	ds_list_clear(thedude);
	ds_list_destroy(thedude);
	if winner.gotten == true {
		if winner.sprite_index == spr_crowbar {
			sprite_index = spr_empty_button;
			with winner {
				sprite_index = spr_gear;
			}
			audio_play_sound(snd_bashbreak, 1, false, global.vol[0], 0, 1.8);
			scr_narratalk("Oh. That's. Oh. Please don't.", snd_narrator_yikes, true);
		}
	}
}