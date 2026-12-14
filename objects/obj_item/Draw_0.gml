draw_self();
if highlighter == true && global.viewsettings == false {
	var putthisback = gpu_get_blendmode();
	gpu_set_blendmode(bm_add);
	draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, c_white, 0.2);
	gpu_set_blendmode(putthisback);
}