extends Node2D

@onready var health_bar: Sprite2D = $health

@onready var default_widht = health_bar.region_rect.size.x
@onready var default_height = health_bar.region_rect.size.y

var max_health: float = 100.0

func update_health(new_health: int) -> void:
	var new_widht = (new_health / max_health) * default_widht
	health_bar.region_rect = Rect2(0, 0, new_widht, default_height)
 
