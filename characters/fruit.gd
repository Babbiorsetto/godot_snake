extends Area2D
class_name Fruit

signal eaten

func _on_area_entered(_area: Area2D) -> void:
	emit_signal("eaten")
	queue_free()
