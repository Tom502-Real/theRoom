var ninjatime = delta_time/1000000;
if poofing == true && pooftimer > 0 && global.viewsettings == false && layer_get_visible(layer) == true {
	sprite_index = spr_poofeffect;
	pooftimer -= ninjatime;
	if pooftimer <= 0 {
		pooftimer = 0.5;
		poofing = false;
		if gotpaper == false {
			sprite_index = spr_rockson_wantpaper;
		} else {
			with obj_item {
				if sprite_index == spr_paperairplane {
					visible = true;
				}
			}
			instance_destroy();
		}
	}
}