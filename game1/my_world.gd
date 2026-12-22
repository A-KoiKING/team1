extends Node2D

@onready var virus_scene = preload("res://virus.tscn")
@onready var guardian_scene = preload("res://guardian.tscn")

# 左上のHP表示用Label
@onready var hp_label = $CanvasLayer/Label

func _ready():
	# VIRUSをインスタンス化
	var virus = virus_scene.instantiate()

	# VIRUSの座標を設定
	virus.position = Vector2(100,300)

	# MyWorldシーンに追加
	add_child(virus)

	# 最初のHPを表示
	update_hp(virus.hp)

	# HPが変化したらLabelを更新
	virus.hp_changed.connect(update_hp)
	
	print("HPシグナル接続完了")

	# APPLEをランダムに3つ生成
	for i in range(3):
		var guardian = guardian_scene.instantiate()

		# ランダムな座標を設定
		var x = randf_range(300, 700)
		var y = randf_range(50, 400)

		guardian.position = Vector2(x, y)

		# MyWorldに追加
		add_child(guardian)


# HP表示を更新する関数
func update_hp(current_hp: int) -> void:
	hp_label.text = "HP: " + str(current_hp)
	
	print("Label更新:", current_hp)
