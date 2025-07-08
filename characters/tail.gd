extends Area2D
class_name Tail

var time_left = 0

func tick():
	time_left -= 1
	if time_left == 0:
		queue_free()

func untick():
	time_left += 1

func will_die_if_ticked() -> bool:
	return time_left <= 1
