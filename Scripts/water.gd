extends MeshInstance3D

# Just plays the flow animation

@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("flow")
