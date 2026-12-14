var duetime = delta_time/1000000;
depth = -y;
audio_sound_gain(walknoise, global.vol[0]);
if global.canfixit == true {
	with obj_gamecontrol {
		camtricks = 0;
	}
}
if canmove == true {
	if (keyboard_check(vk_down) || keyboard_check(ord("S"))) && !(keyboard_check(vk_up) || keyboard_check(ord("W"))) {
		verdir = "down";
		recentdir = verdir;
		vsp = movespd;
	}
	if (keyboard_check(vk_up) || keyboard_check(ord("W"))) && !(keyboard_check(vk_down) || keyboard_check(ord("S"))) {
		verdir = "up";
		recentdir = verdir;
		vsp = -movespd;
	}
	if !(keyboard_check(vk_down) || keyboard_check(ord("S"))) && !(keyboard_check(vk_up) || keyboard_check(ord("W"))) {
		vsp = 0;
	}
	if (keyboard_check(vk_left) || keyboard_check(ord("A"))) && !(keyboard_check(vk_right) || keyboard_check(ord("D"))) {
		dir = "left";
		recentdir = dir;
		hsp = -movespd;
	}
	if (keyboard_check(vk_right) || keyboard_check(ord("D"))) && !(keyboard_check(vk_left) || keyboard_check(ord("A"))) {
		dir = "right";
		recentdir = dir;
		hsp = movespd;
	}
	if !(keyboard_check(vk_left) || keyboard_check(ord("A"))) && !(keyboard_check(vk_right) || keyboard_check(ord("D"))) {
		hsp = 0;
	}
	if vsp == 0 && hsp == 0 {
		audio_pause_sound(walknoise);
		walking = false;
	} else {
		audio_resume_sound(walknoise);
		walking = true;
	}
	var themoves = [hsp * duetime * 100, vsp * duetime * 100];
	if abs(themoves[0]) > 30 {
		themoves[0] = 30 * sign(themoves[0]);
	}
	if abs(themoves[1]) > 30 {
		themoves[1] = 30 * sign(themoves[1]);
	}
	if place_meeting(x + themoves[0], y, obj_solid) && instance_place(x + themoves[0], y, obj_solid).active == true {
		hsp = 0;
		var addlength = 0;
		if dir == "left" {
			addlength = (instance_place(x + themoves[0], y, obj_solid).sprite_width);
		}
		//show_debug_message("Incoming X. Formula " + string((instance_place(x + themoves[0], y, obj_solid).x + addlength - (sign(themoves[0]) * 36))) + " and moves " + string(themoves[0]) + " from " + string(x));
		x = (instance_place(x + themoves[0], y, obj_solid).x + addlength - (sign(themoves[0]) * 23));
		//show_debug_message(x);
	} else {
		x += themoves[0];
	}
	if place_meeting(x, y + themoves[1], obj_solid) && instance_place(x, y + themoves[1], obj_solid).active == true {
		vsp = 0;
		var lengthadd = 0;
		var verpush = 35;
		if verdir == "up" {
			verpush = -21;
			lengthadd = (instance_place(x, y + themoves[1], obj_solid).sprite_height);
			if place_meeting(x, y, obj_totallyrealexit) {
				with obj_gamecontrol {
					if foolmeonce == false {
						camtricks = 1;
					} else {
						camtricks = 2;
					}
				}
			}
		}
		//show_debug_message("Incoming Y. Formula " + string((instance_place(x, y + themoves[1], obj_solid).y + lengthadd - (sign(themoves[1]) * 36))) + " and moves " + string(themoves[1]) + " from " + string(y));
		y = (instance_place(x, y + themoves[1], obj_solid).y + lengthadd - verpush);
		//show_debug_message(y);
	} else {
		y += themoves[1];
	}
	if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_space)) && !instance_exists(myzone) && interacttime <= 0 {
		interacttime = 0.25;
		if global.gothammer == false {
			myzone = instance_create_depth(x, y, depth, obj_interactzone);
			if recentdir == "left" {
				myzone.image_angle = 270;
			} else if recentdir == "right" {
				myzone.image_angle = 90;
			} else if recentdir == "up" {
				myzone.image_angle = 180;
			}
		} else {
			interacttime = 0.8;
			myzone = instance_create_depth(x, y, depth, obj_hammerswing);
			var flippy = 1;
			if dir = "right" {
				flippy = -1;
			}
			myzone.image_xscale = flippy;
		}
	}
	if interacttime > 0 {
		interacttime -= duetime;
		if interacttime <= 0 {
			interacttime = 0;
			if instance_exists(myzone) {
				instance_destroy(myzone);
			}
			myzone = noone;
		}
	}
} else {
	hsp = 0;
	vsp = 0;
	walking = false;
	audio_pause_sound(walknoise);
}