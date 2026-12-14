if recentdir == "down" {
	if walking == false {
		sprite_index = spr_nelly_down;
	} else {
		sprite_index = spr_nelly_down_walk;
	}
	image_xscale = 1;
} else if recentdir == "left" || recentdir == "right" {
	if walking == false {
		sprite_index = spr_nelly_side;
	} else {
		sprite_index = spr_nelly_side_walk; //not that side walk
	}
	if recentdir == "right" {
		image_xscale = -1;
	} else {
		image_xscale = 1;
	}
} else {
	if walking == false {
		sprite_index = spr_nelly_up;
	} else {
		sprite_index = spr_nelly_up_walk;
	}
	image_xscale = 1;
}
draw_self();
if global.debug {
	draw_set_alpha(0.8);
	draw_sprite(spr_player_hitbox, 0, x, y);
	draw_set_alpha(1);
}
if canmove == false {
	draw_set_alpha(0.4);
	if global.canexit == true {
		draw_set_color(c_aqua);
		draw_text(camera_get_view_x(global.cam) + 480, 15, "Menu open or Cutscene in progress - Cannot move");
	} else {
		draw_set_color(c_red);
		draw_text(camera_get_view_x(global.cam) + 480, 15, "Menu Cutscene in progress - Cannot leave");
	}
	draw_set_color(c_white);
	draw_set_alpha(1);
}
if global.narraboss == true {
	var addthisguy = 0;
	var hpcount = 3;
	var filled = 0;
	repeat(3) {
		filled = 0;
		if hp < hpcount {
			filled = 1;
		}
		draw_set_alpha(0.9);
		draw_sprite(spr_heartyhealth, filled, 380 + addthisguy, 50);
		draw_set_alpha(1);
		addthisguy += 100;
		hpcount -= 1;
	}
}