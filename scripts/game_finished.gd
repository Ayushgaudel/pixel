extends Control



func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")



func _on_quit_pressed() -> void:
	get_tree().quit()
	


func _on_guide_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/guide_finished.tscn")


func _on_shop_pressed() -> void:
	var shop = (load("res://scenes/shop.tscn").instantiate())
	add_child(shop)
