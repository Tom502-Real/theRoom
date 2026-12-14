if global.brosaidthat == false {
	global.brosaidthat = true;
	scr_narrashutup();
	scr_narratalk("HEY! Parrying isn't fair!", snd_narrator_noplatypus, false);
}
instance_destroy();