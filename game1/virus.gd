extends Actor

# プレイヤーのレベル
var level: int = 1

# レベルが変わったときの通知
signal level_changed(new_level: int)

# レベルアップ処理
func level_up() -> void:
	level += 1

	# 最大HPを10増やす
	max_hp += 10

	# 現在HPを10回復
	hp = min(hp + 10, max_hp)

	print("レベルアップ！ 現在のレベル:", level)
	print("最大HP:", max_hp)

	level_changed.emit(level)
	hp_changed.emit(hp)

# プレイヤーの最大HP
@export var max_hp: int = 100

# 現在のHP
@onready var hp: int = max_hp

# HPが変化したときに通知する
signal hp_changed(current_hp: int)

# ダメージを受ける処理
func take_damage(damage: int) -> void:

	hp = clamp(hp - damage, 0, max_hp)

	print("現在のHP:", hp)
	
	# HPの変化を通知
	hp_changed.emit(hp)

	# HPが0以下になったら
	if hp <= 0:
		die()


# 死亡処理
func die() -> void:
	print("プレイヤー死亡")
	queue_free()

# 移動速度 (ピクセル/秒)
# export をつけるとTAROのインスペクタで数値を変更できるようになる
@export var speed = 100 


# onready をつけると開始時に表示領域のサイズを取得する
@onready var screen_size = get_viewport_rect().size 
@export var player_bullet_scene = preload("res://player_bullet.tscn")
var can_shoot = true

# 各フレームごとに繰り返し実行される関数
func _process(delta):
	# 移動方向・速度をゼロでクリア
	var velocity = Vector2.ZERO
	# Input.is_action_pressed 関数でキーを押しているかチェック出来る
	if Input.is_action_pressed("right"):
		velocity.x = 1
	if Input.is_action_pressed("left"):
		velocity.x = -1
	if Input.is_action_pressed("down"):
		velocity.y = 1
	if Input.is_action_pressed("up"):
		velocity.y = -1
	# 方向をnormalized 関数で正規化してからspeedをかけると指定した方向に speed(ピクセル/秒)の速さで動く
	velocity = velocity.normalized()*speed 
	# 位置を更新する
	# deltaは前フレームからの経過時間(秒)
	# deltaを速さにかけることでFPSの影響を受けずに移動距離を一定にできる(距離=速さx時間)
	position += velocity*delta
	# 画面外に出ないようにクランプする
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if Input.is_action_pressed("z") and can_shoot:
		shoot()
		can_shoot = false
		await get_tree().create_timer(1.0).timeout
		can_shoot = true
	
	
func shoot() -> void:
	var bullet = player_bullet_scene.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = global_position
