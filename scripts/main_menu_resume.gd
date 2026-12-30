extends Control

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")




func _on_quit_pressed() -> void:
	get_tree().quit()





func _on_shop_pressed() -> void:
	pass # Replace with function body.




func _on_guide_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/guide_resume.tscn")
