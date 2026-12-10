class_name Hurtbox
extends Area2D

@export var health_component: HealthComponent 

var overlapping_enemies: Array[EnemyDamageArea] = []

@onready var damage_timer: Timer = $DamageTimer

func _on_area_entered(area: Area2D) -> void:
	if area is EnemyDamageArea:
		if not overlapping_enemies.has(area):
			overlapping_enemies.append(area)

		if damage_timer.is_stopped():
			_apply_contact_damage()
			damage_timer.start()

func _on_area_exited(area: Area2D) -> void:
	if area is EnemyDamageArea:
		overlapping_enemies.erase(area)

		if overlapping_enemies.is_empty():
			damage_timer.stop()

func _on_damage_timer_timeout() -> void:
	if overlapping_enemies.is_empty():
		return

	_apply_contact_damage()
	damage_timer.start()
	
func _apply_contact_damage() -> void:
	var total_damage: float = 0.0

	for enemy_area in overlapping_enemies:
		if is_instance_valid(enemy_area):
			total_damage += enemy_area.damage

	if total_damage > 0:
		health_component._take_damage(total_damage)
