class_name HealthComponent
extends Node

@export var health_bar: ProgressBar

var maximum_health: float = 12.0
var health: float = 12.0

func _ready() -> void:
	health_bar.max_value = maximum_health
	health_bar.value = health
	
func _process(_delta: float) -> void:
	pass
	
func _take_damage(body) -> void:
	health -= body.damage
	print("Player took damage! Health: ", health)

func _on_hurt_box_body_entered(body: Node2D) -> void:
	if body is Enemy:
		_take_damage(body)
