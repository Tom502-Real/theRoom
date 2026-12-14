x = obj_player.x;
y = obj_player.y;
if place_meeting(x, y, obj_prop) && instance_place(x, y, obj_prop).visible == true {
	var multiple = ds_list_create();
	ds_list_clear(multiple);
	instance_place_list(x, y, obj_prop, multiple, true);
	var lowestinst = instance_place(x, y, obj_prop);
	var counter = 0;
	repeat(ds_list_size(multiple)) {
		if multiple[|counter].depth < lowestinst.depth {
			lowestinst = multiple[|counter];
		}
		counter += 1;
	}
	ds_list_clear(multiple);
	ds_list_destroy(multiple);
	var usethisbro = lowestinst.propid;
	var usethatsis = lowestinst.interact;
	scr_proptext(usethisbro, usethatsis);
	if global.narradistract == false {
		with lowestinst {
			if propid != 2 {
				if interact < maxinteract {
					interact += 1;
				}
			} else {
				with obj_prop {
					if propid == 2 {
						if interact < maxinteract {
							interact += 1;
						}
					}
				}
			}
		}
	}
	show_debug_message(instance_place(x, y, obj_prop).interact);
	instance_destroy();
}