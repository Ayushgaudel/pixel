extends Control




func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")




func _on_quit_pressed() -> void:
	get_tree().quit()





func _on_shop_pressed() -> void:
	add_child(load("res://scenes/shop.tscn").instantiate())



func _on_guide_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/guide.tscn")
