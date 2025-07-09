extends Area2D
class_name Tail

var time_left = 0

func initialize(p_position, p_time_left, p_scale):
	position = p_position
	time_left = p_time_left
	scale = p_scale

func tick():
	time_left -= 1
	if time_left == 0:
		queue_free()

func untick():
	time_left += 1

func will_die_if_ticked() -> bool:
	return time_left <= 1
