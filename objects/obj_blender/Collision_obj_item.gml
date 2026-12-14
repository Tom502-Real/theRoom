if layer_get_visible(layer) == true && global.viewsettings == false {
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
		if winner.sprite_index == spr_tungsten_pile {
			hasfragments = true;
			audio_play_sound(snd_bang, 1, false, global.vol[0], 0, 1.2);
			instance_destroy(winner);
		} else if winner.sprite_index == spr_wire {
			hasplug = true;
			audio_play_sound(snd_poof, 1, false, global.vol[0], 0, 0.8);
			instance_destroy(winner);
		} else if winner.sprite_index == spr_gear {
			hasgear = true;
			audio_play_sound(snd_tink, 1, false, global.vol[0], 0, 0.9);
			instance_destroy(winner);
		}
	}
}