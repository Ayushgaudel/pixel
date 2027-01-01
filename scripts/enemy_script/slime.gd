extends CharacterBody2D
const SPEED: float = 100.0
var target = null
var health: int = 100
var is_alive: bool = true
var strenght: int = 10
var target_in_range: bool = false
const coin = preload("res://scenes/coin.tscn")
const dust_animation = preload("res://scenes/dust_animation.tscn")



@onready var attacktime: Timer = $attacktime

@onready var slime_sound: AudioStreamPlayer2D = $slime_sound
@onready var healthbar: Node2D = $healthbar

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const KNOCKBACK_FORCE: int = 100 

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


func _die() -> void:
	remove_from_group("slime")
	var coin = coin.instantiate()
	coin.position =  position
	get_parent().call_deferred("add_child", coin)
	
	is_alive = false
	animated_sprite_2d.play("die")
	slime_sound.pitch_scale = 0.5
	slime_sound.play()
	$CollisionShape2D.set_deferred("disabled", true)
	$enemy_eye/CollisionShape2D.set_deferred("disabled", true)
	remove_from_group("slime")
	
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

func _on_hitbox_body_exited(body: Node2D) -> void:
		if body.name == "player":
			target_in_range = false
			body.take_damage(strenght)
			attacktime.start()


func _on_attacktime_timeout() -> void:
	if target and target_in_range:
		target.take_damage(strenght)
