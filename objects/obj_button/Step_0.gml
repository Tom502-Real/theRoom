if buttontype > 2 && buttontype < 6 && init == false {
	//var holdthesenums = global.vol;
	//var counterattack = 0;
	//repeat(3) {
		//holdthesenums[counterattack] = (xstart + (holdthesenums[counterattack] * 150) - 150);
	//	counterattack += 1;
	//}
	x = (xstart + (global.vol[buttontype - 3] * 150) - 150); //holdthesenums[buttontype - 3];
	init = true;
}
y = camera_get_view_y(global.cam) + ystart;
if layer_get_visible(layer) == true && buttontype == 9 {
	var puzzler = layer_get_id("inst_puzzle");
	layer_set_visible(puzzler, lastpuzzle);
}