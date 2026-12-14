var tickery = delta_time/1000000;
if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_space)) {
	if nexttimer > proceed {
		nexttimer = proceed;
	}
}
if nexttimer > 0 {
	nexttimer -= tickery;
	if nexttimer < 8.75 && dothelogo == false && didthelogo == false {
		audio_play_sound(snd_logoappear, 1, false, global.vol[0]);
		dothelogo = true;
	}
	if nexttimer < 6 && dothelogo == true {
		dothelogo = false;
		didthelogo = true;
		proceed = 1.5;
	}
	if nexttimer < 1.5 && textdone == false {
		textdone = true;
	}
	if nexttimer < 1 && staticfade == false {
		audio_resume_sound(global.tvstatic);
		audio_sound_gain(global.tvstatic, global.vol[0], 1000);
		audio_resume_sound(global.music);
		audio_sound_gain(global.music, global.vol[1], 800);
		staticfade = true;
	}
	if nexttimer <= 0 {
		with obj_button {
			if buttontype != 6 {
				active = true;
			}
		}
	}
}
visible = layer_get_visible("inst_titlestuffs");