class_name HealthComponent
extends Node

@export var health_bar: ProgressBar

var maximum_health: float = 12.0
var health: float = 12.0
var is_invulnerable: bool = false

func _ready() -> void:
	if health_bar:
		health_bar.max_value = maximum_health
		health_bar.value = health

func _take_damage(amount: float) -> void:
	if health <= 0 or is_invulnerable:
		return

	health = maxf(health - amount, 0.0)

	print("Player health: ", health)

	if health_bar:
		health_bar.value = health

	if health <= 0:
		print("Player died!")
		
func _set_invulnerable(value: bool) -> void:
	is_invulnerable = value
