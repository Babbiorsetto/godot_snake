extends Node2D

@export_range(0.001,.5,.001) var move_time = .2
@export var tile_size = 64
@export var tail_scene: PackedScene
@export var fruit_scene: PackedScene
var inputs = {
	"ui_right": Vector2.RIGHT,
	"ui_left": Vector2.LEFT,
	"ui_up": Vector2.UP,
	"ui_down": Vector2.DOWN
}
var move_direction = "ui_right"
var tails: Array[Tail] = []
var length = 3

func _ready() -> void:
	$Head.tile_size = tile_size
	$Head.refresh()
	$Head.visible = true
	$MoveTimer.wait_time = move_time
	$MoveTimer.start()

func _on_move_timer_timeout() -> void:
	var head_pos = $Head.position
	var moved = $Head.move(inputs[move_direction] * tile_size)
	if moved:
		var scene = tail_scene.instantiate()
		scene.position = head_pos
		tails.append(scene)
		scene.time_left = length
		scene.scale = Vector2.ONE * tile_size/64
		add_child(scene)
		var new: Array[Tail] = []
		for tail in tails:
			if not tail.will_die_if_ticked():
				new.append(tail)
			tail.tick()
		tails = new

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move_direction = dir


func _on_fruit_eaten() -> void:
	length += 1
	for tail in tails:
		tail.untick()
	call_deferred("spawn_fruit")

func spawn_fruit():
	var spawn = randi_range(0,63)
	var pos = Vector2(spawn / 8 * 64, spawn % 8 * 64)
	var scene = fruit_scene.instantiate()
	scene.eaten.connect(_on_fruit_eaten)
	scene.position = pos
	add_child(scene)
