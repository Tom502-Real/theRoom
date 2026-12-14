if hasfragments == true && hasplug == true && hasgear == true {
	audio_play_sound(snd_bang, 1, false, global.vol[0]);
	with obj_button {
		if buttontype == 12 {
			visible = true;
		}
	}
	scr_narrachain(["Well, ahaha... it seems you've really... HAMMERED YOUR POINT HOME.", snd_narrator_butnobodylaughed, false, "*Forced laugh*", snd_narrator_forcedlaugh, false, "Ok. Seriously. You should not have that.", snd_narrator_playerbeingbad, false, "And if you use it to break ANYTHING...", snd_narrator_threat, false, "Leave the important thing ALONE.", snd_narrator_importantthing, false, "It's all I have left now...", snd_narrator_lasthope, false]);
	hasfragments = false;
	hasplug = false;
	hasgear = false;
}