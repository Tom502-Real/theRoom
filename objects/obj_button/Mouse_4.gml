if visible == true && active == true && layer_get_visible(layer) == true {
	if buttontype == 0 && global.viewsettings == false && global.titleactive == true {
		var allofdemlayers = [layer_get_id("inst_titlestuffs"), layer_get_id("fazy_blackout"), layer_get_id("static")];
		layer_set_visible(allofdemlayers[0], false);
		layer_set_visible(allofdemlayers[1], false);
		//layer_set_visible(allofdemlayers[2], true);
		layer_set_visible(allofdemlayers[2], false);
		audio_play_sound(snd_tink, 1, false, global.vol[0]);
		audio_stop_sound(global.music);
		with obj_player {
			visible = true;
			//canmove = true;
		}
		with obj_button {
			if thatguy == true {
				visible = true;
			}
		}
		with obj_gamecontrol {
			gamebegun = true;
		}
		audio_pause_sound(global.tvstatic);
		global.titleactive = false;
	}
	if buttontype == 1 && global.viewsettings == false {
		if global.titleactive == true {
			var setthelayer = [layer_get_id("inst_settings"), layer_get_id("inst_titlestuffs")];
			layer_set_visible(setthelayer[0], true);
			layer_set_visible(setthelayer[1], false);
		} else {
			var layerset = [layer_get_id("inst_settings"), layer_get_id("static"), layer_get_id("fazy_blackout")];
			layer_set_visible(layerset[0], true);
			layer_set_visible(layerset[1], true);
			layer_set_visible(layerset[2], true);
			with obj_player {
				global.canshemove = canmove;
				canmove = false;
			}
			audio_pause_all();
			visible = false;
		}
		audio_resume_sound(global.tvstatic);
		global.viewsettings = true;
	}
	if buttontype == 2 && global.viewsettings == true {
		if global.titleactive == true {
			var satthelayer = [layer_get_id("inst_settings"), layer_get_id("inst_titlestuffs")];
			layer_set_visible(satthelayer[0], false);
			layer_set_visible(satthelayer[1], true);
		} else {
			var layeredcake = [layer_get_id("inst_settings"), layer_get_id("static"), layer_get_id("fazy_blackout")];
			layer_set_visible(layeredcake[0], false);
			layer_set_visible(layeredcake[1], false);
			layer_set_visible(layeredcake[2], false);
			with obj_player {
				canmove = global.canshemove;
			}
			with obj_button {
				if thatguy == true {
					visible = true;
				}
			}
		}
		audio_resume_all();
		if global.titleactive == false {
			audio_pause_sound(global.tvstatic);
		} else {
			audio_pause_sound(obj_gamecontrol.pushynoise);
		}
		global.viewsettings = false;
	}
	if buttontype == 6 && !instance_exists(obj_map) && global.viewsettings == false && global.canexit == true && global.gotpaper == false {
		var pagechange = 0;
		if image_xscale == 1 {
			pagechange = -1;
		} else {
			pagechange = 1;
		}
		with obj_book {
			if (page + pagechange) > -1 && (page + pagechange) <= maxpages {
				page += pagechange;
			}
		}
	}
	if buttontype == 7 {
		game_restart();
	}
	if buttontype == 8 {
		with obj_clawcrane {
			dropping = true;
		}
	}
	if buttontype == 9 && obj_darkness.lightmode == true {
		var puzzly = layer_get_id("inst_puzzle");
		if layer_get_visible(puzzly) == false {
			layer_set_visible(puzzly, true);
			lastpuzzle = true;
			if firstpuzzle == true {
				scr_narrachain(["Oh hey, I remember making this box.", snd_narrator_memories, true, "I hid something in there to keep it safe... ...uhhh, what was it...?", snd_narrator_dudeforgor, true, "Oh well, you'll never crack the code.", snd_narrator_nevercrack, true, "Only RESPECTFUL people that LISTEN TO MY STORIES can understand the code.", snd_narrator_salty, true, "...Or brute force.", snd_narrator_bruteforce, true, "Man, I should really do something about that...", snd_narrator_bugfix, true]);
				firstpuzzle = false;
			}
		} else {
			layer_set_visible(puzzly, false);
			lastpuzzle = false;
		}
	}
	if buttontype == 10 && instance_exists(obj_puzzleboxer) {
		obj_puzzleboxer.puzzleguystuff[mychanger] += 1;
		if obj_puzzleboxer.puzzleguystuff[mychanger] >= 4 {
			obj_puzzleboxer.puzzleguystuff[mychanger] = 0;
		}
	}
	if buttontype == 11 && instance_exists(obj_puzzleboxer) {
		if obj_puzzleboxer.puzzleguystuff[0] == 2 && obj_puzzleboxer.puzzleguystuff[1] == 1 && obj_puzzleboxer.puzzleguystuff[2] == 3 {
			var puzzlery = layer_get_id("inst_puzzle");
			layer_set_visible(puzzlery, false);
			instance_destroy(obj_puzzleboxer);
			with obj_button {
				if buttontype == 9 {
					instance_destroy();
				}
			}
			with obj_item {
				if sprite_index == spr_crowbar {
					visible = true;
				}
			}
			scr_narrachain(["I REMEMBER NOW!!! DON'T USE THAT!!!", snd_narrator_nousethat, true, "IT CAN PRY GEARS OFF OF THINGS, AND-", snd_narrator_prygears, true, "...wait, why am I telling YOU?!", snd_narrator_holdup, true, "Forget I said anything. It's not like you can find a gear out here anyway...", snd_narrator_overconfident, true]);
		}
	}
	if buttontype == 12 {
		global.gothammer = true;
		instance_destroy();
	}
	audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
}