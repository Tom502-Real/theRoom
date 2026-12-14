audio_sound_gain(movenoise, global.vol[0], 0);
hsp = 0;
if global.viewsettings == false {
	if layer_get_visible(layer) == true {
		var tockery = delta_time/10000;
		if butterfingers == true {
			buttertime -= tockery/50;
			if buttertime <= 0 {
				buttertime = 3.6;
				butterfingers = false;
			}
		}
		if dropping == false && butterfingers == false {
			if (keyboard_check(vk_left) || keyboard_check(ord("A"))) && !(keyboard_check(vk_right) || keyboard_check(ord("D"))) {
				hsp = -movespd;
			}
			if (keyboard_check(vk_right) || keyboard_check(ord("D"))) && !(keyboard_check(vk_left) || keyboard_check(ord("A"))) {
				hsp = movespd;
			}
			//if !(keyboard_check(vk_left) || keyboard_check(ord("A"))) && !(keyboard_check(vk_right) || keyboard_check(ord("D"))) {
			//	hsp = 0;
			//}
		} else if dropping == true {
			if dropback == true {
				if droptime > 1 {
					droptime -= tockery/100;
				}
				if droptime <= 1 {
					dropback = false;
					dropping = false;
					droptime = 1;
					newpickup = false;
				}
			} else {
				if droptime < 2.25 {
					droptime += tockery/100;
				}
				if droptime >= 2.25 {
					dropback = true;
					droptime = 2.25;
					if newpickup == false {
						butterfingers = true;
					}
				}
			}
		}
		if hsp != 0 {
			audio_resume_sound(movenoise);
		} else {
			audio_pause_sound(movenoise);
		}
		hsp += random_range(-1.6, 1.6);
		hsp = hsp * tockery;
	} else {
		audio_pause_sound(movenoise);
	}
}
x += hsp;
if x > 600 {
	x = 600;
}
if x < 342 {
	x = 342;
}
image_yscale = droptime;
if place_meeting(x, y, obj_plushie) && butterfingers == false {
	var daplusher = instance_place(x, y, obj_plushie);
	if dropping == false {
		var dowedropit = irandom_range(1, 100);
		if dowedropit == 77 {
			butterfingers = true;
		}
	}
	if daplusher.x > (x - 15) && daplusher.x < (x + 15) {
		daplusher.x = x;
		daplusher.y = bbox_bottom - 8; //((y + (y/2) * image_yscale) - 8);
	}
	if gottathingy == false {
		gottathingy = true;
		newpickup = true;
	}
} else if butterfingers == true {
	with obj_plushie {
		imfalling = true;
	}
	gottathingy = false;
	newpickup = false;
}