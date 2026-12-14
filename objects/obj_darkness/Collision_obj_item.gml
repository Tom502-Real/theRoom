if lightmode == false && layer_get_visible(layer) == true && global.viewsettings == false {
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
		if winner.sprite_index == spr_flashlight {
			lightmode = true;
			scr_narratalk("HISS!!! THE LIGHT!!! IT BURRRRRNS!", snd_narrator_vampire, true);
			audio_play_sound(snd_tink, 1, false, global.vol[0], 0, 1.2);
			with obj_item {
				if sprite_index == spr_wire {
					visible = true;
				}
			}
			with obj_button {
				if buttontype == 9 {
					visible = true;
					active = true;
					show_debug_message("AHAHAAGGAHA");
				}
			}
			instance_destroy(winner);
		}
	}
}