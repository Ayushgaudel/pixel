extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0

var last_direction: Vector2 = Vector2.RIGHT
var attacking: bool = false
@onready var swing_attack: AudioStreamPlayer2D = $swing_attack




func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("attack") and not attacking:
		attack()
		
	process_movement()


	move_and_slide()



func process_movement() -> void:
	var direction := Input.get_vector("left", "right", "up", "down") 
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
	else:
		velocity = Vector2.ZERO
		
	
	process_animation(last_direction)
	
	 
	
	
	
func process_animation(direction: Vector2) -> void:
	if attacking:
		return
	if velocity != Vector2.ZERO:
		play_animation("run", direction)
	else:
		play_animation("idle", direction)

func play_animation(prefix: String, dir: Vector2) -> void:
	if dir.x > 0:
		animated_sprite_2d.flip_h = false
		animated_sprite_2d.play(prefix + "_right")
	
	elif dir.y < 0:
		animated_sprite_2d.play(prefix + "_up")
	elif dir.y > 0:
		animated_sprite_2d.play(prefix + "_down")
	elif dir.x < 0:
		animated_sprite_2d.flip_h = true
		animated_sprite_2d.play(prefix + "_right")
	
	
	





func attack() -> void:
	attacking = true
	play_animation("attack", last_direction)
	swing_attack.play()


func _on_animated_sprite_2d_animation_finished() -> void:
	if attacking:
		attacking = false
