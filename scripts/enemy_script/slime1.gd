extends CharacterBody2D
const SPEED:int = 100.0
var target = null
var health: int = 500
var is_alive: bool = true
var strenght: int = 15
var target_in_range: bool = false
@onready var slime_sound: AudioStreamPlayer2D = $slime_sound
@onready var healthbar: Node2D = $healthbar
@onready var attacktime: Timer = $attacktime

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const dust_animation = preload("res://scenes/dust_animation.tscn")
const KNOCKBACK_FORCE: int = 100 
 
const coin = preload("res://scenes/coin.tscn")




func _ready() -> void:
	healthbar.max_health = health



func _physics_process(delta: float) -> void:
	if is_alive and target:
		_attack(delta)
	
	move_and_slide()



func _attack(delta: float) -> void:
	var direction =  (target.global_position -  global_position).normalized()
	position += direction * SPEED * delta
	animated_sprite_2d.play("jump")

func take_damage(damage: int, attacker_position: Vector2) -> void:
	var dust = dust_animation.instantiate()
	dust.global_position = global_position + Vector2(0, -18)
	get_tree().current_scene.add_child(dust)
	health -= damage
	healthbar.update_health(health)
	if health <= 0:
		_die()
	else:
		slime_sound.play()
		var knockback_direction = (position - attacker_position).normalized()
		var motion = knockback_direction * KNOCKBACK_FORCE
		var collision = move_and_collide(motion, true)
		if collision:
			motion = collision.get_travel()
		var target_position = position + motion		
		var tween = create_tween()
		tween.set_ease(tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", target_position, 0.5)


	
	## three coins drop from boss slime
	var coin1 = coin.instantiate()
	coin1.position = position 
	get_parent().call_deferred("add_child", coin1)

	var coin2 = coin.instantiate()
	coin2.position = position 
	get_parent().call_deferred("add_child", coin2)

	var coin3 = coin.instantiate()
	coin3.position = position 
	get_parent().call_deferred("add_child", coin3)
	
	
	
	
	
func _on_enemy_eye_body_entered(body: Node2D) -> void:
	if body.name == "player":
		target = body

		

func _on_enemy_eye_body_exited(body: Node2D) -> void:
	if body.name == "player" and is_alive:
		target = null
		animated_sprite_2d.play("idle")	
		

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name == "player":
		target_in_range = true
		body.take_damage(strenght)
		attacktime.start()



func _on_attacktime_timeout() -> void:
	if target and target_in_range:
		target.take_damage(strenght)


func _on_hitbox_body_exited(body: Node2D) -> void:
	if body.name == "player":
		target_in_range = false

func _die() -> void:
	remove_from_group("slime")
	is_alive = false
	animated_sprite_2d.play("die")
	slime_sound.pitch_scale = 0.5
	slime_sound.play()
	$CollisionShape2D.set_deferred("disabled", true)
	$enemy_eye/CollisionShape2D.set_deferred("disabled", true)
	remove_from_group("slime")
