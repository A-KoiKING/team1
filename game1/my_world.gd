extends Node2D

@onready var virus_scene = preload("res://virus.tscn")
@onready var guardian_scene = preload("res://guardian.tscn")

# HP表示用Label
@onready var hp_label = $CanvasLayer/Label

# レベル表示用Label
@onready var level_label = $CanvasLayer/LevelLabel

# プレイヤーを保存する変数
var player = null


func _ready() -> void:

	# VIRUSを生成
	player = virus_scene.instantiate()

	# プレイヤーの名前を設定
	player.name = "VIRUS"

	# 初期位置
	player.position = Vector2(100, 300)

	# シーンに追加
	add_child(player)

	# HPの初期表示
	update_hp(player.hp)

	# レベルの初期表示
	update_level(player.level)

	# HP変更シグナル
	player.hp_changed.connect(update_hp)

	# レベル変更シグナル
	player.level_changed.connect(update_level)

	print("HP・LEVELシグナル接続完了")

	# GUARDIANを3体生成
	for i in range(3):

		var guardian = guardian_scene.instantiate()

		# ランダムな位置
		var x = randf_range(300, 700)
		var y = randf_range(50, 400)

		guardian.position = Vector2(x, y)

		# 敵を追加
		add_child(guardian)

		# MyWorldシーンに追加
		add_child(guardian)

# HP表示を更新
func update_hp(current_hp: int) -> void:
	hp_label.text = "HP: " + str(current_hp)


# レベル表示を更新
func update_level(new_level: int) -> void:
	level_label.text = "LEVEL: " + str(new_level)
