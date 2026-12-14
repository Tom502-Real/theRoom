var iamspeed = delta_time/1000000;
audio_sound_gain(pushynoise, global.vol[0], 0);
if gamebegun == true {
	if global.viewsettings == false && ending == false {
		speedtime += iamspeed;
	}
	if speedtime > 0.8 && beginningscript == false {
		beginningscript = true;
		scr_narrachain(["Wha- AHH!", snd_narrator_begin, false, "Nonononono--- You- You aren't supposed to be in here!", snd_narrator_younohere, false, "NOT YET!!!", snd_narrator_notyet, false, "P-Please... just wait I-", snd_narrator_pleasehold, false, "I'm not ready!!!", snd_narrator_bronotready, false, "Ugh, this is too soon...", snd_narrator_toosoon, false, "...", snd_narrator_ugh1, false, "Well, um, I...", snd_narrator_wellI, false, "Suppose I'll just have to work with what I've got!", snd_narrator_suppose, false, "Haha...", snd_narrator_hahagasp, false, "...crud.", snd_narrator_crud, false, "...Let's see here, where's the greeting script...", snd_narrator_greetingscript, false, "Oh! There we go!", snd_narrator_ohtherewego, false, "Ahem!", snd_narrator_ahem, false, "Greetings, dearest player of mine.", snd_narrator_greetingsplayer, false, "I am your humble Narrator.", snd_narrator_humble, false, "I'm... sorry to disappoint, but...", snd_narrator_disappoint, false, "Well, this was supposed to be an rpg.", snd_narrator_rpg, false, "But, um...", snd_narrator_butum, false, "...your arrival was a bit earlier than I was expecting.", snd_narrator_earlybird, false, "As such, I'm sorry to say that this is it.", snd_narrator_thisisit, false, "Yes, you heard me right.", snd_narrator_notdeaf, false, "This singular room. It's all I got done.", snd_narrator_singleroom, false, "No way to win, no way to lose...", snd_narrator_aloserisntyou, false, "Not even much to explore.", snd_narrator_jailbaby, false, "I swear I wasn't procrastinating-- I tried REALLLLY hard to get this done on time!", snd_narrator_gamejam, false, "Please... don't be too harsh.", snd_narrator_ratepreformance, false, "A-- At least you've got Nelly!", snd_narrator_nelly, false, "She was supposed to be the main character.", snd_narrator_mainchara, false, "Here, why don't you take a bit of a look around?", snd_narrator_lookaround, true, "I didn't get a chance to add in textboxes, but...", snd_narrator_toolazyfortextbox, true, "I can just... talk about the thingy myself! Yeah!", snd_narrator_wannarant, true, "Go ahead! I'll be waiting.", snd_narrator_sorrytokeepyouwaiting, true]);
	}
	if beginningscript == true && global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) == snd_narrator_lookaround {
		with obj_player {
			canmove = true;
		}
	}
	if cuttimer > 0 && global.viewsettings == false {
		cuttimer -= iamspeed;
		layer_set_visible(camlayer, true);
		if cuttimer <= 1.1 {
			scr_narrashutup();
			global.canfixit = true;
			with obj_prop {
				if propid == 6 {
					audio_play_sound(snd_bashbreak, 1, false, global.vol[0]);
					visible = false;
					sprite_index = spr_forcefield;
					with obj_item {
						if sprite_index == spr_tungsten_pile {
							visible = true;
						}
					}
					propid = 8;
					interact = 0;
				}
			}
		}
		if cuttimer <= 0 {
			scr_narrachain(["WHAT.", snd_narrator_what, false, "...Okay, even ignoring how that shouldn't work-", snd_narrator_shouldntwork, false, "YOU SHOULDN'T HAVE BEEN TRYING.", snd_narrator_shouldnttry, false, "...Whatever.", snd_narrator_whateva, false, "Since apparently, STEEL BARRIERS can't stop you...", snd_narrator_steelbarrier, false, "*Flwoom*", snd_forcefield, false, "MAYBE THIS CAN.", snd_narrator_maybethiscan, false, "...Oh, and by the way?", snd_narrator_snarkybtw, false, "I'M TAKING MY MAP BACK.", snd_narrator_divorce, false]);
			cuttimer = 0;
		}
	}
	if global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) == snd_forcefield {
		with obj_prop {
			if propid == 8 {
				visible = true;
			}
		}
	}
	if instance_exists(obj_map) && global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) == snd_narrator_divorce {
		instance_destroy(obj_map);
		audio_play_sound(snd_ripkey, 1, false, global.vol[0], 0, 2);
		with obj_prop {
			if propid == 7 {
				interact = 0;
			}
		}
		with obj_button {
			if buttontype == 6 {
				active = true;
			}
		}
	}
	if !instance_exists(obj_map) && global.talkingnoise == noone && alrset2 == false {
		with obj_player {
			canmove = true;
		}
		alrset2 = true;
	}
	if global.narradistract == false && instance_exists(obj_book) && obj_book.page > 0 && global.gotpaper == false {
		if booktries == 0 {
			scr_narrachain(["WOAH THERE!!! BUDDY!", snd_narrator_woahbuddy, false, "Look, I'm not saying reading is BAD or anything-", snd_narrator_readingbad, false, "But THIS BOOK IS BANNED.", snd_narrator_bookbanning, false, "There are much more interesting stories you should hear instead.", snd_narrator_uncoolstory, false, "Why not the story of my beloved Planttub? That one's my FAVORITE!", snd_narrator_playsfavorites, false, "I've been known to get really sucked into telling that one...", snd_narrator_suckedin, false]);
			global.canexit = false;
			global.distractable = true;
		} else if booktries == 1 {
			scr_narrachain(["OooooOoOoOo... I am... your SUBCOOONCIOUS...", snd_narrator_subconcious, true, "Yoooooou really hate that booook...", snd_narrator_HATESbooks, true, "You should hear the Planttub story insteeeAAAd...", snd_narrator_betterstory, true, "*Aggressive coughing*", snd_narrator_coughing, true, "Man, that voice kills my throat-", snd_narrator_killthroat, true, "ER, YOOOUUURRR THROOOAT! In your mind..! Yeah.", snd_narrator_mindthroat, true]);
		}
		with obj_book {
			page = 0;
		}
		if booktries < 2 {
			booktries += 1;
		}
	}
	if global.narradistract == true && instance_exists(obj_book) && obj_book.page > 0 && audio_sound_get_asset(global.talkingnoise) != snd_narrator_mumblejibber && rude == false {
		scr_narrashutup();
		scr_narrachain(["*Muffled talking*", snd_narrator_mumblejibber, false, "*Muffled talking*", snd_narrator_mumblejibber, false]);
		rude = true;
		show_debug_message("Sorry bro");
	}
	if booktries == 1 && global.talkingnoise == noone && global.gotpaper == false && global.canexit == false {
		global.canexit = true;
	}
	if global.narradistract == true && global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) == snd_narrator_thanksforlistening {
		if instance_exists(obj_player) {
			with obj_player {
				canmove = false;
			}
		}
		global.menuopen = false;
		with obj_button {
			if thatguy == true {
				instance_destroy();
			}
		}
	}
	if global.narradistract == true && global.talkingnoise == noone && ending == false && rude == false {
		ending = true;
		depth = -999998;
		audio_play_sound(snd_whitefade, 1, false, global.vol[0]);
	}
	if global.gotpaper == true && global.viewsettings == false && huhtimer > 0 {
		huhtimer -= iamspeed;
		if huhtimer <= 0 {
			if huhtimes == 0 {
				scr_narrachain(["...What was that...?!", snd_narrator_wuzzat, false, "HEY! Were... you even listening to me?!", snd_narrator_offend, false, "Why, I oughta--", snd_narrator_oughta, false, "...You read it.", snd_narrator_reddit, false, "Now, now! BUDDY.", snd_narrator_nownowbuddy, false, "What you just read is a sacred truth of this world.", snd_narrator_sacredtruth, false, "One that you- REALLY- shouldn't know.", snd_narrator_reallyshouldnt, false, "If I were you...", snd_narrator_yourshoes, false, "I'd forget you ever read it.", snd_narrator_forget, false]);
				global.canexit = false;
				huhtimes = 1;
			} else if huhtimes == 1 {
				scr_narrachain(["...Maybe... Maybe I'm judging a bit too fast, here.", snd_narrator_speedjudge, true, "Sorry! Sorry. Maybe... you didn't read it.", snd_narrator_denial, true, "You at least didn't see the back, right?", snd_narrator_cope, true, "...As long as you didn't...", snd_narrator_ensure, true, "We're cool.", snd_narrator_wecoolbro, true]);
				huhtimes = 2;
			} else if huhtimes == 2 {
				scr_narrachain(["...", snd_narrator_stunned, false, "...YOU-HOO-HOO!!!", snd_narrator_yoohoohoo, false, "...DID NOT.", snd_narrator_didnot, false, "Just do that.", snd_narrator_justdothat, false, "YOU DIDN'T JUST DO THAT.", snd_narrator_puredenial, false, "OH-HO. HA! BWAHAHAHAHAHA!!!!!", snd_narrator_manical, false, "THAT'S IT!!!! THAT'S MY LAST STRAW!", snd_narrator_laststraw, false, "YOU CAN BREAK THE ROOM.", snd_narrator_breakroom, false, "YOU CAN BREAK ME.", snd_narrator_breakme, false, "BUT YOU. CANNOT. BREAK. THE PLANTTUB.", snd_narrator_breakplanttub, false, "THAT IS A CRIME...", snd_narrator_acrime, false]);
				huhtimes = 3;
			} else {
				scr_narrachain(["...PUNISHABLE BY DEATH!!!", snd_narrator_romantimes, false, "SCREW THE RULES, I DON'T CARE ANYMORE! TAKE THIS!!!", snd_narrator_unhinged, false]);
				huhtimes = 4;
			}
			huhtimer = 0;
		}
	}
	if global.talkingnoise == noone && global.gotpaper == true && huhtimes == 1 && global.canexit == false {
		huhtimer = 0.4;
		global.canexit = true;
	}
	if global.talkingnoise == noone && global.gothammer == true && huhtimer == 0 {
		if huhtimes == 3 {
			huhtimer = 2;
			layer_set_visible(camlayer, true);
			var homeygrounds = layer_get_id("Floor_Good");
			layer_set_visible(homeygrounds, false);
			with obj_prop {
				if propid == 8 {
					instance_destroy();
				}
			}
			instance_destroy(obj_totallyrealexit);
			with obj_button {
				if thatguy == true {
					instance_destroy();
				}
			}
			global.endingtype = "bad";
			audio_play_sound(snd_bang, 1, false, global.vol[0], 0, 0.5);
		} else if huhtimes == 4 && instance_exists(obj_player) {
			with obj_player {
				canmove = true;
			}
			global.narraboss = true;
		}
	}
	if global.narraboss == true && ending == false {
		if !instance_exists(obj_bomb) {
			instance_create_depth(480, 0, depth, obj_bomb);
		}
	}
	relevantlayers = [layer_get_id(global.menutype + "Menu_BG"), layer_get_id(global.menutype + "inst_menu")];
	if global.menutype == "Claw_" {
		relevantlayers[2] = layer_get_id(global.menutype + "Frontbit");
	}
	if global.menuopen == true {
		if layer_get_visible(relevantlayers[0]) == false {
			layer_set_visible(relevantlayers[0], true);
		}
		if layer_get_visible(relevantlayers[1]) == false {
			layer_set_visible(relevantlayers[1], true);
		}
		if global.menutype == "Claw_" && layer_get_visible(relevantlayers[2]) == false {
			layer_set_visible(relevantlayers[2], true);
		}
		if global.menutype == "Bed_" {
			var gettheguy = false;
			with obj_button {
				if buttontype == 10 {
					gettheguy = lastpuzzle;
				}
			}
			if layer_get_visible(layer_get_id("inst_puzzle")) == false {
				layer_set_visible(layer_get_id("inst_puzzle"), gettheguy);
			}
		}
		if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_space)) && global.canexit == true {
			global.menuopen = false;
			audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
			with obj_player {
				canmove = true;
			}
		}
	}
	if global.menuopen == false {
		if layer_get_visible(relevantlayers[0]) == true {
			layer_set_visible(relevantlayers[0], false);
		}
		if layer_get_visible(relevantlayers[1]) == true {
			layer_set_visible(relevantlayers[1], false);
		}
		if global.menutype == "Claw_" && layer_get_visible(relevantlayers[2]) == true {
			layer_set_visible(relevantlayers[2], false);
		}
		if layer_get_visible(layer_get_id("inst_puzzle")) == true {
			layer_set_visible(layer_get_id("inst_puzzle"), false);
		}
	}
	if camtricks == 0 {
		audio_pause_sound(pushynoise);
		layer_set_visible(camlayer, false);
		if (timesshoved != 0) && global.talkingnoise == noone && alrset == false {
			with obj_player {
				canmove = true;
			}
			alrset = true;
		}
		if audio_sound_get_asset(global.talkingnoise) == snd_bang {
			layer_set_visible(camlayer, true);
			with obj_prop {
				if propid == 6 {
					visible = true;
				}
			}
		}
		if audio_sound_get_asset(global.talkingnoise) == snd_narrator_veryveryinteresting && setotherthingy == false {
			audio_play_sound(snd_tink, 1, false, global.vol[0]);
			setotherthingy = true;
			with obj_prop {
				if propid == 7 {
					visible = true;
				}
			}
			instance_activate_object(obj_solid);
			with obj_solid {
				active = true;
			}
		}
	}
	if camtricks == 1 {
		layer_set_visible(camlayer, true);
		cameraaddy += 0.5;
		audio_resume_sound(pushynoise);
		if cameraaddy >= 60 {
			cameraaddy = 0;
			camtricks = 0;
			with obj_player {
				canmove = false;
			}
			alrset = false;
			audio_play_sound(snd_tink, 1, false, global.vol[0]);
			if timesshoved == 0 {
				//NOTE: Don't forget narrachain here
				scr_narrachain(["AAappp- DAP DAP DUH DAP NOP NOPE NAP.", snd_narrator_aapdap, false, "What are you DOING?!", snd_narrator_watchadoin, false, "I already told you, There IS NO EXIT.", snd_narrator_digitalcirc, false, "This room is literally all that exists for this game.", snd_narrator_oneroomwonder, false, "If you were to step out into the void...", snd_narrator_stepvoid, false, "GOD! The glitches would run wild!", snd_narrator_glitchesroamfree, false, "They would destroy EVERYTHING.", snd_narrator_everythingdestroy, false, "Happened to a buddy of mine once.", snd_narrator_mybuddyeric, false, "Ay- Anyways, don't... don't do that again...", snd_narrator_dontagain, false]); //yaaaay you didn't forget
			} else if timesshoved == 1 {
				scr_narrachain(["H-h-HEY! CUT IT OUT!", snd_narrator_cutitout, false, "I'm serious! Everything is at risk the moment you step outside!", snd_narrator_broserious, false, "Do you not comprehend the danger?!?!", snd_narrator_incomprehensibledanger, false, "I thought the LITERAL ROOM getting dragged along would give a hint...", snd_narrator_takeahint, false]);
			} else if timesshoved == 2 {
				foolmeonce = true;
				scr_narrachain(["STOPIT.", snd_narrator_stopit, false, "STOP, CEASE, HALT.", snd_narrator_stopceasehalt, false, "...you're doing it on PURPOSE, aren't you?!?!", snd_narrator_busted, false, "OhHO, well then! BUDDY!", snd_narrator_wellthenbuddy, false, "I'm afraid I can't allow that.", snd_narrator_cantallow, false, "Let's SEE HOW YOU HANDLE...", snd_narrator_handle, false, "*BANG*", snd_bang, false, "...THIS!!!!!", snd_narrator_this, false, "...", snd_narrator_quiet, false, "W-wait, I'm not... boring you, am I...?!", snd_narrator_notboring, false, "OH NONONO!!!!", snd_narrator_ohnonono, false, "THAT'S WHY YOU WANTED TO LEAVE ME!", snd_narrator_leaveme, false, "Uhm, wait a moment! I can make this more...", snd_narrator_tenna, false, "INTERESTING!", snd_narrator_veryveryinteresting, false]);
			}
			timesshoved += 1;
		}
	}
	if camtricks == 2 {
		audio_resume_sound(pushynoise);
		layer_set_visible(camlayer, true);
	}
	camera_set_view_pos(global.cam, cameraaddx, cameraaddy);
	if ending == true {
		if endtime < 2 {
			endtime += iamspeed;
			if endtime >= 2 {
				audio_play_sound(mus_winner, 0, true, global.vol[1]);
				instance_deactivate_all(true);
				instance_activate_object(obj_narrator);
				instance_activate_object(obj_button);
				var getendstuffs = layer_get_id("inst_ending");
				layer_set_visible(getendstuffs, true);
				var wantthisnum = 0;
				if global.endingtype == "bad" {
					wantthisnum = 1;
				} else if global.endingtype == "planttub" {
					wantthisnum = 2;
				}
				var usethistime = global.endingtimes[wantthisnum];
				//var ilostcount = 0;
				//repeat(3) {
				//	if global.endingtimes[ilostcount] == wantthisnum {
				//		usethistime = global.endingtimes[ilostcount];
				//	}
				//	ilostcount++;
				//}
				if usethistime > speedtime || usethistime == -1 {
					ini_open("roomy_settings.ini");
					ini_write_real("End Times", "ending_" + global.endingtype, speedtime);
					ini_close();
				}
			}
		}
	}
}