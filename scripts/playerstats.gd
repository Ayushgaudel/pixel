extends Node

var health: int = 300
var max_health = 300
var coins: int = 0
var hit_power: float = 1.0

func reset() -> void:
	health = max_health
	coins = 0
