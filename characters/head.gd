extends Area2D
class_name Head

@onready var ray = $RayCast2D

func initialize(tile_size: int):
	position = position.snapped(Vector2.ONE * tile_size)
	position = position + Vector2.ONE * tile_size/2
	scale = Vector2.ONE * tile_size/64

## moves head if it can be moved.
## returns whether the head moved or not 
func move(offset: Vector2) -> bool:
	rotation = offset.angle()
	ray.force_raycast_update()
	if not ray.is_colliding():
		position += offset
		return true
	return false
