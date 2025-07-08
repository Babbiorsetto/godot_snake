extends Area2D

var tile_size = 64
@onready var ray = $RayCast2D

func _ready() -> void:
	position = position.snapped(Vector2.ONE * tile_size)
	position = position + Vector2.ONE * tile_size/2

func move(offset: Vector2):
	rotation = offset.angle()
	ray.force_raycast_update()
	if not ray.is_colliding():
		position += offset
		return true
	return false
