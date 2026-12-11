class_name FocusComponent
extends Node

@export var focus_bar: ProgressBar

var maximum_focus: float = 100.0
var minimum_focus: float = 0.0

var focus_gain_rate: float = 0.2
var focus_loss_rate: float = 0.4

func _ready() -> void:
	focus_bar.max_value = maximum_focus
	focus_bar.min_value = minimum_focus

func _gain_focus() -> void:
	focus_bar.value += focus_gain_rate

func _loose_focus() -> void:
	focus_bar.value -= focus_loss_rate

func _get_focus_multiplier():
	var focus_multiplier: float 
		
	if (focus_bar.value < 25):
		focus_multiplier = 1.0
	elif (focus_bar.value >= 25 && focus_bar.value < 50):
		focus_multiplier = 1.25
	elif (focus_bar.value >= 50 && focus_bar.value < 75):
		focus_multiplier = 1.50
	elif (focus_bar.value >= 75 && focus_bar.value < 100):
		focus_multiplier = 1.75
	else:
		focus_multiplier = 2.0
	
	return focus_multiplier
	
