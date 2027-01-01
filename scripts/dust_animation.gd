extends AnimatedSprite2D



func _ready() -> void:

	play("dust")




func _process(delta: float) -> void:
	modulate.a -= delta * 3
	if modulate.a <= 0.0:
		queue_free()
