extends CanvasLayer
@onready var fade_overlay: ColorRect = $fade_overlay

func fade(to_alpha: float) -> void:
	var tween:= create_tween()
	tween.tween_property(fade_overlay, "modulate:a", to_alpha, 1.5) 
	await tween.finished


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu_resume.tscn")
