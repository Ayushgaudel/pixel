extends CanvasLayer
@onready var fade_overlay: ColorRect = $fade_overlay

func fade(to_alpha: float) -> void:
	var tween:= create_tween()
	tween.tween_property(fade_overlay, "modulate:a", to_alpha, 1.5) 
	await tween.finished


func _on_menu_button_pressed() -> void:
	var menu = load("res://scenes/main_menu_resume.tscn").instantiate()
	add_child(menu)
	get_tree().paused = true


func _on_shop_game_scene_pressed() -> void:
	var shop = load("res://scenes/shop.tscn").instantiate()
	add_child(shop)
