dohighlight = true;
if active == true && layer_get_visible(layer) == true && visible == true {
	audio_play_sound(snd_hoverchirp, 1, false, global.vol[0]);
}