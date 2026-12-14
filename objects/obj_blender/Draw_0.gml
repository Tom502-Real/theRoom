if hasplug == true {
	draw_sprite(spr_blenderwire, 0, x, y);
}
if hasfragments == true {
	draw_sprite(spr_blendertungsten, 0, x, y);
}
draw_self();
if hasgear == true {
	draw_sprite(spr_blendergear, 0, x, y);
}