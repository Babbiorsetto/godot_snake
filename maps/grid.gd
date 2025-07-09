extends Node2D

@export_range(0.001,.5,.001) var move_time = .2
@export var tile_size = 64
@export var tail_scene: PackedScene
@export var fruit_scene: PackedScene

@onready var head = $Head
@onready var move_timer = $MoveTimer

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
	head.initialize(tile_size)
	head.visible = true
	move_timer.wait_time = move_time
	move_timer.start()

func _on_move_timer_timeout() -> void:
	var head_pos = head.position
	var moved = head.move(inputs[move_direction] * tile_size)
	if moved:
		# Leave one piece of tail where you moved from
		var scene = tail_scene.instantiate()
		scene.initialize(head_pos, length, Vector2.ONE * tile_size/64)
		tails.append(scene)
		add_child(scene)
		# Update all of the tail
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
