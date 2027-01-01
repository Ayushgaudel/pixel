extends Node2D


var level: int = 1
var current_level_root: Node = null
@onready var hud: CanvasLayer = $hud


func _ready() -> void:
	current_level_root = get_node("levelroot")
	_load_level(level)


func _load_level(level_number: int) -> void:
	if current_level_root:
		remove_child(current_level_root)
		current_level_root.queue_free()
	var level_path = "res://scenes/levels/level%s.tscn" % level_number
	current_level_root = load(level_path).instantiate() 
	add_child(current_level_root)
	current_level_root.name = "levelroot"
	_setup_level(current_level_root)
	$hud/level_label.text = "Level " + str(level_number)

func _setup_level(level_root: Node) -> void:
	var exit = level_root.get_node_or_null("Exit")

	if exit:
		exit.body_entered.connect(_on_exit_body_entered)
	var player = level_root.get_node_or_null("player")
	if player:
		player.died.connect(_on_player_died)
	
	
	
func _on_player_died() -> void:
	await get_tree().create_timer(1.0).timeout
	await hud.fade(1.0)
	
	level = 1
	Playerstats.reset()
	_load_level(level)
	await hud.fade(0.0)

func _on_exit_body_entered(body: Node2D) -> void:

	if body.name == "player" and get_tree().get_nodes_in_group("slime").is_empty():
		level += 1
		if level > 4:
			get_tree().call_deferred("change_scene_to_file", "res://scenes/game_finished.tscn")
		else:
			call_deferred("_load_level", level)


func _process(delta: float) -> void:
	$hud/slime_left.text = "SLIMES LEFT: " + str(get_tree().get_nodes_in_group("slime").size())
	
	
	
	
	
	
	
	
	
	
	
	##
