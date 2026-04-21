extends Node3D

class_name OutroScene

@onready var outro_animation = $OutroAnimation

func _ready():
	outro_animation.play("RESET")
	outro_animation.play("outro")

func subtitle(message):
	Events.subtitle.emit(message, 5.0)
