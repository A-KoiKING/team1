extends Area2D

# 敵の体力
@export var hp = 3

# 敵の弾
@export var enemy_bullet_scene = preload("res://enemy_bullet.tscn")

func _ready() -> void:
	# プレイヤーの弾との衝突を検知
	area_entered.connect(_on_area_entered)

	while true:
		shoot()
		await get_tree().create_timer(1.0).timeout

# 弾を発射
func shoot() -> void:
	var bullet = enemy_bullet_scene.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = global_position

# プレイヤーの弾が当たったとき
func _on_area_entered(area):
	if area.is_in_group("player_bullet"):
		# HPを1減らす
		hp -= 1
		print("appleの残りHP:", hp)

		# 当たった弾を削除
		area.queue_free()

		# HPが0になったら消える
		if hp <= 0:
			queue_free()
