extends Area2D

@export var bullet_scene: PackedScene

func _ready() -> void:
	while true:
		shoot()
		await get_tree().create_timer(1.0).timeout

func shoot() -> void:
	print("撃った")

	var bullet = bullet_scene.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = global_position
