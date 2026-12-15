extends Node2D

@onready var virus_scene = preload("res://virus.tscn")

# 左上のHP表示用Label
@onready var hp_label = $CanvasLayer/Label


func _ready():
	# VIRUSをインスタンス化
	var virus = virus_scene.instantiate()

	# VIRUSの座標を設定
	virus.position = Vector2(100, 100)

	# MyWorldシーンに追加
	add_child(virus)

	# 最初のHPを表示
	update_hp(virus.hp)

	# HPが変化したらLabelを更新
	virus.hp_changed.connect(update_hp)
	
	print("HPシグナル接続完了")


# HP表示を更新する関数
func update_hp(current_hp: int) -> void:
	hp_label.text = "HP: " + str(current_hp)
	
	print("Label更新:", current_hp)
