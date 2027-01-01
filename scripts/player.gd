extends CharacterBody2D
signal died 
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_damage: AudioStreamPlayer2D = $player_damage
@onready var healthbar: Node2D = $healthbar
@onready var coin_label: Label = get_node("/root/main/hud/coin_label")

const SPEED = 300.0
@onready var hitbox: Area2D = $hitbox
var hitbox_offset: Vector2
var last_direction: Vector2 = Vector2.RIGHT
var attacking: bool = false
var hit_power: int = 25

var max_health: int 
var health: int 
var alive: bool = true 
var coin_counter = 0

@onready var damage_cooldown: Timer = $damage_cooldown

var regain_time: float = 0.0

@onready var swing_attack: AudioStreamPlayer2D = $swing_attack


func _ready() -> void:
	health = Playerstats.health
	max_health = Playerstats.max_health 
	hitbox_offset = hitbox.position
	hitbox.monitoring = false
	healthbar.max_health = max_health
	healthbar.update_health(health)
	set_count(Playerstats.coins)
	
	
	
	
func _physics_process(delta: float) -> void:
	

	if alive:
		regenerate(delta)
		if Input.is_action_just_pressed("attack") and not attacking:
			attack()
			
		if attacking:
			velocity = Vector2.ZERO
			return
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
		hitbox.monitoring = false



func update_hitbox_offset() -> void:
	var x := hitbox_offset.x
	var y := hitbox_offset.y
	
	if last_direction == Vector2.LEFT:
		hitbox.position = Vector2(-x, y)
	elif last_direction.x > 0:
		hitbox.position = Vector2(x, y)
	elif last_direction.y < 0:
		hitbox.position = Vector2(0, -x + 20)
	elif last_direction.y > 0:
		hitbox.position = Vector2(0, x + 30)
		


func _on_hitbox_body_entered(body: Node2D) -> void:
	if  attacking and body.name.begins_with("slime"): 
		body.take_damage(hit_power, position)
		


func take_damage(amount: int) -> void:
	regain_time = 0.0
	if not alive:
		return
	if damage_cooldown.time_left > 0:
		return  
	regain_time = 0
	player_damage.play()
	health -= amount
	healthbar.update_health(health)
	Playerstats.health = health 
	damage_cooldown.start()
	print(health)
	if health <= 0:
		die()



func die() -> void:
	animated_sprite_2d.play("dying")
	alive = false
	await animated_sprite_2d.animation_finished  
	died.emit()
	

func regenerate(delta: float) -> void:
	regain_time += delta
	if regain_time >= 4.0 and health < max_health:
		health = min(health + 10, max_health)
		Playerstats.health = health
		healthbar.update_health(health)    # this redraws the bar
		regain_time = 3.0
		
		

func set_count(new_coin_count: int) -> void:
	coin_counter= new_coin_count
	coin_label.text = "COIN: " + str(coin_counter)
	Playerstats.coins = coin_counter





func _on_coin_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		$coin_sound.play()
		set_count(coin_counter + 1)
		area.queue_free() 
