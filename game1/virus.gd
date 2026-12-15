extends Actor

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
