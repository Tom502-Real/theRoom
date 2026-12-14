if gotten == true {
	x = 70;
	y = 170;
	if sprite_index == spr_tungsten_pile {
		x = 60;
		y = 150;
	}
	if sprite_index == spr_paper {
		x = 55;
		y = 260;
	}
	if sprite_index == spr_paperairplane || sprite_index == spr_flashlight || sprite_index == spr_wire {
		y = 260;
	}
	if sprite_index == spr_crowbar || sprite_index == spr_gear {
		x = 80;
		y = 350;
	}
}
if global.driggydrag == id {
	global.driggydrag = noone;
}