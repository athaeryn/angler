extends Node3D

class_name PassingSection

@export var depth: float
@export var look_at_target: Node3D
@export var animation_player: AnimationPlayer 

signal complete

var current_depth: float = 0.0

func enter():
	print("super.enter")
	if animation_player:
		animation_player.play("run")
		await animation_player.animation_finished
		complete.emit()
	else:
		print("No animation_player, just start_looking()")
		start_looking()
		
func set_depth(d: float):
	current_depth = d

func start_looking():
	Events.set_look_at_target.emit(look_at_target)
	
func stop_looking():
	Events.set_look_at_target.emit(null)
