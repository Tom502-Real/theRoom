dropping = false;
droptime = 1; //previously known as downtime
movenoise = audio_play_sound(snd_walk, 1, true, 1, 0, 2);
audio_pause_sound(movenoise);
hsp = 0;
movespd = 4;
dropback = false;
butterfingers = false;
buttertime = 3.6;
newpickup = true;
gottathingy = false;