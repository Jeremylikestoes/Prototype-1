class_name Enemy
extends CharacterBody2D


@onready var player: CharacterBody2D = get_parent().get_node("Player")
@onready var sprite: Sprite2D = $Sprite2D

var speed: float = 75.0
var health: float = 5.0
var damage: float = 1.0
var should_chase: bool = false


func _physics_process(delta: float) -> void:
	if should_chase:
		var target_position = player.global_position
		var direction: Vector2 = (target_position - global_position).normalized()
		
		velocity = lerp(velocity, direction * speed, 8.5 * delta)
		move_and_slide()
		
		if direction.x > 0:
			sprite.flip_h = false
		elif direction.x < 0:
			sprite.flip_h = true

func _on_enter_area_body_entered(body: Node2D) -> void:
	if body == player:
		should_chase = true

func _on_exit_area_body_exited(body: Node2D) -> void:
	if body == player:
		should_chase = false
		
func _take_damage(bullet: Bullet) -> void:
	health -= bullet.bullet_damage
	print("Enemy took damage! Health: ", health)
	
	if health <= 0:
		queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Bullet:
		print("Bullet detected!")
		print("Bullet damage: ", area.bullet_damage)
		_take_damage(area)
		print("Enemy health: ", health)
