if obj_player.canmove == true {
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
		if winner.sprite_index == spr_keyitem && propid == 6 {
			global.canfixit = false;
			with obj_player {
				canmove = false;
			}
			with obj_gamecontrol {
				cuttimer = 2.2;
				camtricks = 2;
				layer_set_visible(camlayer, true);
			}
			instance_destroy(winner);
		}
	}
}