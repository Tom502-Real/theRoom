draw_self();
if propid == 3 && instance_exists(obj_fatrat) {
	draw_sprite(spr_counterrat, 0, x, y);
}
if propid == 7 && instance_exists(obj_map) {
	if special == false {
		draw_sprite(spr_bookshelf_map, 0, x, y);
	} else {
		draw_sprite(spr_bookshelf_map_torn, 0, x, y);
	}
}