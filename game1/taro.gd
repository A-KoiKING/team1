extends Actor


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):

	
	# Input.is_action_just_pressed 関数でキーを押しているか「1度だけ」チェック出来る
	if Input.is_action_just_pressed("a"):
		# CanvasLayerを使ってHUDを作る
		# $"../CanvasLayer/Label" でCanvasLayer内にあるLabelノードを参照できる
		$"../CanvasLayer/Label".text = "Hello"
		$"../CanvasLayer/Label".show()
	if Input.is_action_just_pressed("s"):
		$"../CanvasLayer/Label".hide()
