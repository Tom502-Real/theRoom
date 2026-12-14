draw_self();
if page > 0 && page < maxpages {
	draw_sprite(spr_storypages, page - 1, x, y);
}