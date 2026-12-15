extends Node2D

@onready var virus_scene = preload("res://virus.tscn")
@onready var apple_scene = preload("res://apple.tscn")

func _ready():
	# VIRUSを生成
	var virus = virus_scene.instantiate()
	virus.position = Vector2(100, 300)
	add_child(virus)

	# APPLEをランダムに3つ生成
	for i in range(3):
		var apple = apple_scene.instantiate()

		# ランダムな座標を設定
		var x = randf_range(300, 700)
		var y = randf_range(50, 400)

		apple.position = Vector2(x, y)

		# MyWorldに追加
		add_child(apple)
