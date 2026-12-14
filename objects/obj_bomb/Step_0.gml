if dir == "down" {
	y += 5;
}
if y > room_height {
	instance_destroy();
}