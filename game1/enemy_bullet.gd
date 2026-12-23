extends Area2D

@export var damage: int = 10

func _process(delta):
	position.x -= 300 * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		area.take_damage(damage)
		queue_free()
