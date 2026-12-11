class_name Player
extends CharacterBody2D

@export var state_machine: StateMachine
@export var health_component: HealthComponent
@export var gun: Gun
@export var animated_sprite: AnimatedSprite2D

var speed: float = 120.0

func _ready() -> void:
	health_component.died.connect(_on_player_died)

func _process(_delta: float) -> void:
	if get_local_mouse_position().x != 0:
		animated_sprite.flip_h = get_local_mouse_position().x < 0

func _physics_process(delta: float) -> void:
	state_machine._update(_get_direction(), delta)

func _get_direction() -> Vector2:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	return direction.round().normalized()
	
func _on_player_died() -> void:
	print("PLAYER DEATH HANDLED")

	set_physics_process(false)
	set_process_input(false)
	
	gun.set_process(false)
	gun.set_physics_process(false)
