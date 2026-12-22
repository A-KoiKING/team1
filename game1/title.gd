extends CanvasLayer

# ゲーム開始
func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://my_world.tscn")

# ゲームを終了
func _on_exit_button_pressed() -> void:
	get_tree().quit()
