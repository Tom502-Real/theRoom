function scr_narratalk(text = "Test String", vocal = snd_narrator_test, interuptable = true) {
	if global.interupt == true && global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) != vocal {
		audio_stop_sound(global.talkingnoise);
		global.talkingnoise = noone;
		with obj_narrator {
			showtext = "";
			talktime = 0;
			istalking = false;
			talkspot = 0;
			sayarray = false;
			thingstosaytoyourplayer = [];
		}
	}
	if global.talkingnoise == noone {
		var doloop = false;
		if vocal == snd_narrator_mumblejibber {
			doloop = true;
		}
		global.talkingnoise = audio_play_sound(vocal, 0, false, global.vol[2]);
		var longtalk = audio_sound_length(vocal);
		global.interupt = interuptable;
		with obj_narrator {
			istalking = true;
			showtext = text;
			talktime = longtalk;
			saythatagain = doloop;
		}
	}
}
function scr_narrachain(inputarray = ["Test String", snd_narrator_test, true]) {
	var allowed = false;
	if global.interupt == true && global.talkingnoise != noone && audio_sound_get_asset(global.talkingnoise) != inputarray[1] {
		audio_stop_sound(global.talkingnoise);
		global.talkingnoise = noone;
		with obj_narrator {
			showtext = "";
			talktime = 0;
			istalking = false;
		}
	}
	if global.talkingnoise == noone {
		allowed = true;
	}
	if allowed == true {
		with obj_narrator {
			thingstosaytoyourplayer = inputarray;
			sayarray = true;
			talkspot = 0;
		}
		scr_narratalk(inputarray[0], inputarray[1], inputarray[2]);
	}
}
function scr_narrashutup() {
	if global.talkingnoise != noone {
		audio_stop_sound(global.talkingnoise);
		global.talkingnoise = noone;
		with obj_narrator {
			showtext = "";
			talktime = 0;
			istalking = false;
			talkspot = 0;
			sayarray = false;
			thingstosaytoyourplayer = [];
		}
	}
}
function scr_proptext(prop_id = 0, inter = 0) {
	switch prop_id {
		case 0:
			scr_narratalk();
		break;
		case 1:
		if global.distractable == false {
			scr_narrachain(["The Planttub of Friendship. My most prized possession.", snd_narrator_planttub, true, "It actually isn't supposed to be in here, but I needed emotional support.", snd_narrator_emotionalsupport, true]);
		} else {
			global.narradistract = true;
			//VVV WARNING: LONGEST LINE IN THE GAME BELOW!!!
			scr_narrachain(["Aha, I just KNEW you'd want to hear!", snd_narrator_knewit, false, "Ok, buckle up, cuz this one's kinda crazy...", snd_narrator_buckleup, false, "*AHEM*, So one day.", snd_narrator_sooneday, false, "Me and a buncha my disembodied voice friends met up in person for once.", snd_narrator_howdoyoudothat, false, "I- I know, I know, it was... kinda hard...", snd_narrator_somewhatdifficult, false, "But anyway, we were all there. Sunny day.", snd_narrator_allthere, false, "Now, where exactly where we, you may ask?", snd_narrator_wherethehellarewe, false, "Oh-ho, well, that's... A good question, actually...", snd_narrator_hopelesslylost, false, "I think we were in like-- a... forest, of some kind?", snd_narrator_someforest, false, "And there was this greenhouse there.", snd_narrator_greenhouse, false, "So, we were like, 'Ok, let's get us some plants.'", snd_narrator_mmmplants, false, "They were running a sale, after all!", snd_narrator_sale, false, "And we went inside, and were all like-", snd_narrator_wentinside, false, "'WoooOOooOah. That's some crazy plantage.'", snd_narrator_crazyplantage, false, "There had to be, like... at LEAST 3.", snd_narrator_atleast3, false, "Sooo, we looked around, and all of us got a plant of some variety.", snd_narrator_allgotplants, false, "But the issue was... We were kinda just... handed them? Directly?", snd_narrator_issue, false, "What I mean by that is, uh... THERE WERE NO POTS.", snd_narrator_nopots, false, "Wuh??? How do you sell plants but not pots???", snd_narrator_potconfused, false, "So we went up, kinda confused, and just asked.", snd_narrator_justask, false, "Do you know what the lady behind the counter told us?", snd_narrator_ladybehindcounter, false, "Bet you'll never guess.", snd_narrator_neverguess, false, "WHOOPS! Time's up!", snd_narrator_timeup, false, "Turns out, the greenhouse was running a cross-promo- tional deal with a nearby bathroom supply factory.", snd_narrator_crosspromo, false, "Strange deal, I know, but it explains the sale...", snd_narrator_strangedeal, false, "And then, we were like... 'Ok, but how does this get us pots?'", snd_narrator_getpots, false, "And it turns out, we had two options thanks to the deal.", snd_narrator_twooptions, false, "One was the very bathtub you see in here today.", snd_narrator_verybathtub, false, "We... decided against, the toilet.", snd_narrator_notoilets, false, "(Wouldn'tve been large enough, anyways...)", snd_narrator_notlarge, false, "So we all got a bathtub, and filled it with our plants.", snd_narrator_oopsallbathtub, false, "But then, I had an idea.", snd_narrator_hadidea, false, "I was like, 'Hey guys, you wanna turn this into a bonding experience?'", snd_narrator_bonding, false, "And they were all like- 'HECK YEAH!!!'", snd_narrator_heckyeah, false, "So, we filled eachother's bathtubs with our plants...", snd_narrator_friendshipmoment, false, "And just like that, boom. A new symbol of friendship is born.", snd_narrator_friendsymbol, false, "Course, lugging it all back to our homes was a different story...", snd_narrator_lug, false, "(It's... kinda hard when you don't have arms, after all...)", snd_narrator_struggles, false, "But at the very least,", snd_narrator_veryleast, false, "we now all had a Planttub of friendship to call our own.", snd_narrator_storyending, false, "Thanks for listening, by the way. Not many people do that.", snd_narrator_thanksforlistening, false, "You know what? Perhaps I judged you too soon.", snd_narrator_youknowwhat, false, "While telling this story to you, I actually put together a special little something for listening to me.", snd_narrator_rewardtime, false, "I hope you like it!", snd_narrator_hopeulikeit, false]);
		}
		break;
		case 2:
			if inter == 0 {
				scr_narrachain(["Ahh, the bed. Too bad I never added sleeping...", snd_narrator_insomnia, true, "Not that you would have gotten much.", snd_narrator_notmuch, true, "It's too dark to check for monsters under the bed.", snd_narrator_minecraftref, true,  "...What? It's a reasonable fear to have.", snd_narrator_lowkunderstood, true]);
			}
			global.menuopen = true;
			audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
			with obj_player {
				canmove = false;
			}
			global.menutype = "Bed_";
		break;
		case 3:
			if inter == 0 {
				scr_narrachain(["The mini-kitchen! I heard a lot of game developers", snd_narrator_minikitchen, true, "(like yours truly)", snd_narrator_trulyyours, true, "use blenders a lot, so I just had to have one of these.", snd_narrator_notthatblender, true,  "...the rat has overdue rent, by the way...", snd_narrator_overdue, true]);
			} else if inter == 1 {
				scr_narrachain(["Now that I'm thinking about it...", snd_narrator_brois, true, "I have no clue why these things are so popular with game developers.", snd_narrator_noclue, true, "What could a kitchen tool have to do with 3d modeling?!", snd_narrator_againwrongblender, true, "So bizarre.", snd_narrator_howbizarre, true]);
			}
			global.menuopen = true;
			audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
			with obj_player {
				canmove = false;
			}
			global.menutype = "Kitchen_";
		break;
		case 4:
			if inter == 0 {
				scr_narrachain(["The claw machine! These things are EVERYWHERE.", snd_narrator_clawmachine, true, "Sure, most are rigged, but...", snd_narrator_rigged, true]);
			} else if inter == 1 {
				scr_narrachain(["I've heard some people say this is a 'Crane Game'.", snd_narrator_cranerant, true, "UTTER NONSENSE!", snd_narrator_utternonsense, true, "It's very clearly a CLAW MACHINE, as you move a CLAW.", snd_narrator_notcrane, true, "And the CLAW cares NOT for RHYMES.", snd_narrator_clawcaresnot, true]);
			}
			global.menuopen = true;
			audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
			with obj_player {
				canmove = false;
			}
			global.menutype = "Claw_";
		break;
		case 5:
			if inter == 0 {
				scr_narrachain(["I ran out of ideas, so I just put this useless bench in here.", snd_narrator_uselessbench, true, "I'm... serious, you can't even sit on it...", snd_narrator_cantsit, true]);
			}
			if inter == 1 {
				scr_narrachain(["A- Again, it's... literally useless.", snd_narrator_useless, true, "I probably should have gotten rid of it ages ago...", snd_narrator_agesago, true]);
			}
			if inter == 2 {
				scr_narratalk("You LOVE to make me repeat myself, don't you.", snd_narrator_repeat, true);
			}
		break;
		case 6:
			scr_narrachain(["Taking a moment to inspect my handiwork, huh?", snd_narrator_inspection, true, "Well, good. I believe you'll find it's impenetrable!", snd_narrator_impenetrable, true, "...Ignore the lock.", snd_narrator_ignorelock, true]);
		break;
		case 7:
			if inter == 0 {
				if instance_exists(obj_map) {
					scr_narrachain(["You like it? It's a highly sophisticated world map.", snd_narrator_worldmap, true, "I drew it in 5 seconds.", snd_narrator_only5, true, "This is what the game's territory would have looked like!", snd_narrator_territory, true, "...Well, give or take a few details.", snd_narrator_giveortake, true]);
				} else {
					scr_narrachain(["Oh, you actually read?", snd_narrator_actuallyread, true, "I thought that had fallen out of favor with the modern generation.", snd_narrator_favormodern, true]);
				}
			}
			global.menuopen = true;
			audio_play_sound(snd_buttonpush, 1, false, global.vol[0]);
			with obj_player {
				canmove = false;
			}
			global.menutype = "Shelf_";
		break;
		case 8:
			scr_narrachain(["A forcefield of nothing but PURE ENERGY-", snd_narrator_madwithpower, true, "This time, with 102% less locks!", snd_narrator_102less, true, "These things aren't cheap you know!", snd_narrator_expensive, true, "...uh, in fact, I could only afford one...", snd_narrator_broke, true, "...please don't break anything else...", snd_narrator_plead, true]);
		break;
	}
}