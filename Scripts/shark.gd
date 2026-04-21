extends Node3D

# Just plays the swim animation, there might be a better way to do this but idk

@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("Swim")
