highlighter = true;
if global.viewsettings == false && visible == true && (gotten == true || layer_get_visible(layer) == true) {
	audio_play_sound(snd_hoverchirp, 1, false, global.vol[0]);
}