extends Node2D

@export_range(0,1,.01) var move_time = .2
@export var tile_size = 64
var inputs = {
	"ui_right": Vector2.RIGHT,
	"ui_left": Vector2.LEFT,
	"ui_up": Vector2.UP,
	"ui_down": Vector2.DOWN
}
var move_direction = "ui_right"

func _ready() -> void:
	$Head.tile_size = tile_size
	$MoveTimer.wait_time = move_time
	$MoveTimer.start()

func _on_move_timer_timeout() -> void:
	$Head.move(inputs[move_direction] * tile_size)

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move_direction = dir
