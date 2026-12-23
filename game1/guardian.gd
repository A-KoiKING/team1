extends Actor

# @onready var APPLE: Node2D = $"../APPLE"
# @export var speed: float = 150.0

const BULLET_SCENE = preload("res://enemy_bullet.tscn")

@export var speed := 200.0

# 敵の体力
@export var hp = 3

var direction := Vector2.ZERO
var change_time := 0.0

func _ready() -> void:
	# プレイヤーの弾との衝突を検知
	area_entered.connect(_on_area_entered)
	
	while true:
		shoot()
		await get_tree().create_timer(1.0).timeout

func _process(delta: float) -> void:
	change_time -= delta
	
	if change_time <= 0:
		change_time = 0.5
		
		direction = Vector2(
			randf_range(-1.0, 1.0),
			randf_range(-1.0, 1.0)
		).normalized()
		
	position += direction * speed * delta
	
	position.x = clamp(position.x, 240.0,770.0)
	position.y = clamp(position.y, 30.0,370.0)
	
func shoot() -> void:
	var bullet = BULLET_SCENE.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = global_position
	
# プレイヤーの弾が当たったとき
func _on_area_entered(area: Area2D) -> void:

	if area.is_in_group("player_bullet"):

		hp -= 1

		print("GUARDIANの残りHP:", hp)

		area.queue_free()

		if hp <= 0:

			# MyWorldからプレイヤーを取得
			var world = get_parent()

			if world.player != null and is_instance_valid(world.player):
				world.player.level_up()

			queue_free()

	
# func _physics_process(delta: float) -> void:
#	var direction: Vector2 = global_position.direction_to(APPLE.global_position)
#	global_position += direction * speed * delta
