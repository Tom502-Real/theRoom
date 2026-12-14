if global.driggydrag == id && global.viewsettings == false {
	x = mouse_x - (sprite_get_width(sprite_index)/2);
	y = mouse_y - (sprite_get_height(sprite_index)/2);
}
if gotten == true {
	depth = -9500;
} else if sprite_index == spr_paper && obj_book.page == obj_book.maxpages {
	visible = true;
} else if sprite_index == spr_paper {
	visible = false;
}