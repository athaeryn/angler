extends Node3D

class_name IntroScene

# Handles playing the intro animation when the player presses <space>
# Emits intro_complete signal so game can change scenes

@onready var intro_animation = $IntroAnimation

var played = false

func _ready():
	intro_animation.play("RESET")

func _input(event):
	if event.is_action_pressed("ui_accept") && not played:
		played = true
		intro_animation.play("intro_fly")
		await intro_animation.animation_finished
		Events.intro_complete.emit()
	
	if event.is_action_pressed("ui_cancel"):
		played = true
		Events.intro_complete.emit()

func subtitle(message):
	Events.subtitle.emit(message, 5.0)
