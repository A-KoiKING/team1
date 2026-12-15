extends Area2D

@export var enemy_bullet_scene = preload("res://enemy_bullet.tscn")

func _ready() -> void:
	while true:
		shoot()
		await get_tree().create_timer(1.0).timeout

func shoot() -> void:
	var bullet = enemy_bullet_scene.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = global_position
