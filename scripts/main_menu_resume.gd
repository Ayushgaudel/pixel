extends Control





func _on_quit_pressed() -> void:
	get_tree().quit()





func _on_shop_pressed() -> void:
	add_child(load("res://scenes/shop.tscn").instantiate())




func _on_guide_pressed() -> void:
	add_child(load("res://scenes/guide_resume.tscn").instantiate())


func _on_resume_pressed() -> void:
	get_tree().paused = false
	queue_free()
