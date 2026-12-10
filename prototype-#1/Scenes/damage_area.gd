class_name EnemyDamageArea
extends Area2D

var damage: float = 1.0

func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		print("Player detected!")
