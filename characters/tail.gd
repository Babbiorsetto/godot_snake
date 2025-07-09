extends Area2D
class_name Tail

var time_left = 0
var texture0 = load("res://assets/textures/tail.png")
var texture1 = load("res://assets/textures/tail_angle.png")

func initialize(p_position, p_time_left, p_scale, p_rotation, p_type):
	position = p_position
	time_left = p_time_left
	scale = p_scale
	rotation = p_rotation
	if p_type == 0:
		$Sprite2D.texture = texture0
	elif p_type == 1:
		$Sprite2D.texture = texture1

func tick():
	time_left -= 1
	if time_left == 0:
		queue_free()

func untick():
	time_left += 1

func will_die_if_ticked() -> bool:
	return time_left <= 1
