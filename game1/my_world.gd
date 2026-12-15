extends Node2D

@onready var virus_scene = preload("res://virus.tscn")


# Called when the node enters the scene tree for the first time.
func _ready():
	print(get_script())
	# HANAKO をインスタンス化
	var virus = virus_scene.instantiate()
	# インスタンス化したHANAKOの座標をセットf
	virus.position = Vector2(100,300)
	# MyWorldシーンにHANAKOを追加
	add_child(virus)


# Called every frame. 'delta' is the elapsed time since the previous frame.
