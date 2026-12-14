var saythisline = irandom_range(0, 2);
var listylist = [snd_narrator_hup, snd_narrator_ugh2, snd_narrator_rah, "HUP!", "UGH!", "RAH!"];
scr_narratalk(listylist[saythisline + 3], listylist[saythisline], true);
dir = "down";