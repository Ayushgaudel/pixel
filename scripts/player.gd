extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_damage: AudioStreamPlayer2D = $player_damage

const SPEED = 300.0
@onready var hitbox: Area2D = $hitbox
var hitbox_offset: Vector2
var last_direction: Vector2 = Vector2.RIGHT
var attacking: bool = false
var hit_power: int = 22
var max_health: int 
var health: int 
@onready var damage_cooldown: Timer = $damage_cooldown



@onready var swing_attack: AudioStreamPlayer2D = $swing_attack


func _ready() -> void:
	health = Playerstats.health
	max_health = Playerstats.max_health 
	hitbox_offset = hitbox.position

func _physics_process(_delta: float) -> void:
	hitbox.monitoring = false
	if Input.is_action_just_pressed("attack") and not attacking:
		attack()
		
	process_movement()


	move_and_slide()



func process_movement() -> void:
	var direction := Input.get_vector("left", "right", "up", "down") 
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
		update_hitbox_offset()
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
	animated_sprite_2d.flip_h = false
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
	hitbox.monitoring = true
	swing_attack.play() 
	play_animation("attack", last_direction)


func _on_animated_sprite_2d_animation_finished() -> void:
	if attacking:
		attacking = false




func update_hitbox_offset() -> void:
	var x := hitbox_offset.x
	var y := hitbox_offset.y
	
	match last_direction:
		Vector2.LEFT:
			hitbox.position = Vector2(-x, y)
			
		Vector2.RIGHT:
			hitbox.position = Vector2(x, y)
			
		Vector2.UP:
			hitbox.position = Vector2(0, -x+20)
			
		Vector2.DOWN:
			hitbox.position = Vector2(0, x + 30)
					
	

		


func _on_hitbox_body_entered(body: Node2D) -> void:
	if  attacking and body.name.begins_with("slime"): 
		body.take_damage(hit_power, position)
		



func take_damage(amount: int) -> void:
	if damage_cooldown.time_left > 0:
		return  
	player_damage.play()
	health -= amount
	Playerstats.health = health 
	damage_cooldown.start()
